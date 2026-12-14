{-# LANGUAGE DataKinds #-}
{-# LANGUAGE OverloadedStrings #-}

-- | The observations behind the @witness-rendering@ legacy binding (LTD-DSL-003). Each row is
-- @key, role, value@ and states what the shipped render did with the witnesses it was handed:
-- it decides nothing. The independent oracle owns every expected value.
--
-- * @placement-ignored@ — the node a workload renders on is the node the placement fold
--   assigned it; a twin supply with a different node renders a different node name.
-- * @requests-changed@ — the requests on the wire are the four quantities the sealed source
--   carries; a twin source that changes one quantity changes that request alone.
-- * @claim-bytes-changed@ — the claim a StatefulSet renders is as large as the volume the
--   source sizes; a twin source with a different size renders a different claim.
module SpineWitness (witnessRenderingSection) where

import Amoebius.Capacity.RenderSource
  ( K8sObjectIdentity (K8sObjectIdentity)
  , ProvisionedDeploymentParts (..)
  , ProvisionedPartWitness (CapacitySchedulerPart, ManagedCapacityAdmissionPart, NamespacePart, ServiceWorkloadPart)
  , ReconcileMode (ServerSideApply)
  , RenderActivation (AfterBootstrapAddonCutover, AfterManagedCapacityReady, BootstrapSchedulerStage, Immediate)
  , RenderSourceCandidate (..)
  , RenderSourceOwner (CapabilityServiceOwner, DeploymentGlobalOwner)
  , provisionRenderSources
  )
import Amoebius.Capacity.Types
  ( CpuOvercommitPolicy (NoCpuOvercommit)
  , Node (..)
  , NodeCapacity (..)
  , NodeRole (..)
  , HostEnvironment (NativeLinux)
  , Workload (..)
  , emptyStorageDemand
  , exactResourceEnvelope
  )
import Amoebius.Capacity.Vector (ResourceVector (..))
import Amoebius.Dsl.Topology (ComputeEngine (KindEngine), NodeSupply (FixedSupply), mkTopology)
import Amoebius.Manifest.K8sObject (K8sObject (..), ObjectSpec (..), PodTemplate (..))
import Amoebius.Manifest.Render (RenderRefusal (UnattestedScope), renderCandidates)
import Amoebius.Manifest.Types (K8sObjectKind (..), ResourceRequirements (..))
import Amoebius.Placement.Witness (epochNamed, place)
import Amoebius.Scope.Attested (attest, principalAttestation, scopeStamp)
import Amoebius.Test.ScopeFixture (fixtureIdentityText)
import Amoebius.Vocabulary (Architecture (Amd64), Quantity (..), linuxCpuDetected, quantityValue)
import Data.Aeson (Value (..), decodeStrict)
import Data.Aeson qualified as Aeson
import Data.Aeson.KeyMap qualified as KeyMap
import Data.ByteString qualified as ByteString
import Data.ByteString.Lazy qualified as Lazy
import Data.List.NonEmpty (NonEmpty (..))
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Set qualified as Set
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Encoding
import Numeric.Natural (Natural)
import System.Directory (createDirectoryIfMissing)
import System.FilePath ((</>))

-- | Write the observation table @witness-rendering.tsv@ beneath the given directory.
witnessRenderingSection :: FilePath -> IO ()
witnessRenderingSection suite = do
  createDirectoryIfMissing True suite
  let baseFields = Map.fromList [("kind", "Deployment"), ("cpu", "2"), ("memory", "3"), ("ephemeral-storage", "5"), ("pod-slots", "7")]
      twinFields = Map.insert "cpu" "4" baseFields
      volumeFields size = Map.fromList [("kind", "StatefulSet"), ("volume-bytes", size)]
      placedOn nodeId fields = renderOne nodeId fields
      workloadOf objects = [pod | object <- objects, objectIdentity object == K8sObjectIdentity "objectstore/assets/member-0", WorkloadSpec _ pod <- [objectSpec object]]
      nodeNames objects = Text.intercalate "," [maybe "none" id (podNodeName pod) | pod <- workloadOf objects]
      requests objects = Text.intercalate ";" [vectorText (resourceRequests (podResources pod)) | pod <- workloadOf objects]
      claimBytes objects = Text.intercalate "," [maybe "none" id (claimOf object) | object <- objects, objectKind object == PersistentVolumeClaimKind]
      show' = either (const "refused") id
      baseline = placedOn "kind-host-1" baseFields
      moved = placedOn "kind-host-2" baseFields
      changed = placedOn "kind-host-1" twinFields
      sized = placedOn "kind-host-1" (volumeFields "4096")
      resized = placedOn "kind-host-1" (volumeFields "8192")
  ByteString.writeFile (suite </> "witness-rendering.tsv") $ Encoding.encodeUtf8 $ Text.unlines $ map (Text.intercalate "\t")
    [ ["placement-ignored", "positive", show' (nodeNames <$> baseline)]
    , ["placement-ignored", "negative", show' (nodeNames <$> moved)]
    , ["requests-changed", "positive", show' (requests <$> baseline)]
    , ["requests-changed", "negative", show' (requests <$> changed)]
    , ["claim-bytes-changed", "positive", show' (claimBytes <$> sized)]
    , ["claim-bytes-changed", "negative", show' (claimBytes <$> resized)]
    , ["control", "inventory", Text.pack (show (either (const False) (not . null) baseline))]
    ]

natText :: Natural -> Text
natText = Text.pack . show

vectorText :: ResourceVector -> Text
vectorText vector = Text.intercalate "," [natText (quantityValue (resourceCpu vector)), natText (quantityValue (resourceMemory vector)), natText (quantityValue (resourceEphemeralStorage vector)), natText (quantityValue (resourcePodSlots vector))]

-- | The size the rendered claim carries, read back from the object's own wire body.
claimOf :: K8sObject -> Maybe Text
claimOf object = case decodeStrict (Lazy.toStrict (Aeson.encode (objectSpec object))) of
  Just (Object spec) -> case KeyMap.lookup "contents" spec of
    Just (Object contents) -> case KeyMap.lookup "claimBytes" contents of
      Just (Number size) -> Just (Text.pack (show (truncate size :: Integer)))
      _ -> Nothing
    _ -> Nothing
  _ -> Nothing

-- | Render one source through the placement of its one workload on a single named node.
renderOne :: Text -> Map Text Text -> Either RenderRefusal [K8sObject]
renderOne nodeId fields = case (placed, sources) of
  (Right witness, Right set) -> do
    identity <- either (const (Left refusalFixture)) Right (fixtureIdentityText "fixture" "renderer")
    nested <- either (const (Left refusalFixture)) Right $ attest (principalAttestation identity) $ \scope ->
      renderCandidates (Map.fromList [(owner, scopeStamp scope) | owner <- [DeploymentGlobalOwner, CapabilityServiceOwner "assets"]]) witness (epochNamed "generation-1") set
    nested
  _ -> Left refusalFixture
 where
  refusalFixture = UnattestedScope "witness-rendering fixture"
  node =
    Node
      { nodeId = nodeId
      , nodeHostId = "kind-host"
      , nodeEnvironment = NativeLinux
      , nodeCapacity = NodeCapacity (ResourceVector 16 64 500 110) NoCpuOvercommit Map.empty
      , nodeTaints = Set.empty
      , nodeDetected = linuxCpuDetected Amd64
      , nodeRole = KindWorker
      }
  workload =
    Workload
      { workloadId = "objectstore/assets/member-0"
      , workloadEnvelope = exactResourceEnvelope (ResourceVector 1 1 1 1)
      , workloadStorage = emptyStorageDemand
      , workloadAttachments = []
      , workloadTolerations = Set.empty
      , workloadAntiAffinity = Nothing
      }
  placed = either (const (Left ())) (\topology -> either (const (Left ())) Right (place topology [workload])) (mkTopology KindEngine (FixedSupply (node :| [])))
  identity = K8sObjectIdentity "objectstore/assets/member-0"
  member =
    RenderSourceCandidate
      { candidateMapKey = identity
      , candidateIdentity = identity
      , candidateOwner = CapabilityServiceOwner "assets"
      , candidateFields = fields
      , candidateReconcileMode = ServerSideApply
      , candidateActivation = AfterBootstrapAddonCutover
      , candidateWitness = ServiceWorkloadPart "assets"
      }
  everything = member : globals
  sources = provisionRenderSources (ProvisionedDeploymentParts (Set.fromList (map candidateMapKey everything)) everything)
  globals =
    [ global "global/namespace" NamespacePart Immediate
    , global "global/capacity-scheduler" CapacitySchedulerPart BootstrapSchedulerStage
    , global "global/managed-capacity-admission" ManagedCapacityAdmissionPart AfterManagedCapacityReady
    ]
  global name witness activation =
    RenderSourceCandidate
      { candidateMapKey = K8sObjectIdentity name
      , candidateIdentity = K8sObjectIdentity name
      , candidateOwner = DeploymentGlobalOwner
      , candidateFields = Map.empty
      , candidateReconcileMode = ServerSideApply
      , candidateActivation = activation
      , candidateWitness = witness
      }
