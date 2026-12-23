{-# LANGUAGE OverloadedStrings #-}

-- | Observations behind the Phase-6 legacy bindings (LTD-DSL-005, -007, -008). Each
-- analyzer writes @<analyzer>.tsv@ of @case, role, value@ rows from the shipped lowering,
-- AST checker and scope authority; the independent oracle owns every expected value.
module SpineExtensionLegacy (linkedExtensionsSection, extensionAstSection', attestedScopeSection) where

import Amoebius.Dsl.Decode (decodeRoot)
import Amoebius.Dsl.Encode (encodeRaw)
import Amoebius.Dsl.Examples.Extensions (loweringInputs)
import Amoebius.Dsl.Examples.Extensions.SourceInputs (closedApiInputs, conformanceRoleInputs, extensionInputs)
import Amoebius.Dsl.Extensions (scopeAuthorities)
import Amoebius.Dsl.Import (freezeText)
import Amoebius.Dsl.Spec qualified as Spec
import Amoebius.Extension.AstCheck
import Amoebius.Extension.Calculi (mergeExtensions)
import Amoebius.Extension.Capability (declaredCapabilityName)
import Amoebius.Extension.Linked qualified as Linked
import Amoebius.Scope.Attested qualified as Scope
import Amoebius.Test.ScopeFixture (fixtureIdentityText)
import Amoebius.Vocabulary (CapabilityArm (InferenceEngine))
import Data.ByteString qualified as ByteString
import Data.List.NonEmpty qualified as NonEmpty
import Data.Map.Strict qualified as Map
import Data.Text (Text)
import Data.Text qualified as Text
import Data.Text.Encoding qualified as Encoding
import Data.Text.IO qualified as TextIO
import SpineExtensionRuntime (inferenceRenderInputs, renderScopeOutcome)
import System.Directory (createDirectoryIfMissing)
import System.FilePath ((</>))

writeRows :: FilePath -> FilePath -> [[Text]] -> IO ()
writeRows suite name rows = do
  createDirectoryIfMissing True suite
  ByteString.writeFile (suite </> name) (Encoding.encodeUtf8 (Text.unlines (map (Text.intercalate "\t") rows)))

pairRows :: [(Text, Text, Text)] -> [[Text]]
pairRows pairs = [[name, role, value] | (name, positive, negative) <- pairs, (role, value) <- [("positive", positive), ("negative", negative)]]
  <> [["control", "inventory", Text.pack (show (not (null pairs)))]]

-- | LTD-DSL-005: the linked extension closure reaches lowering, and an unlinked request is refused.
linkedExtensionsSection :: FilePath -> IO ()
linkedExtensionsSection suite = do
  inputs <- either (fail . Text.unpack) pure loweringInputs
  let decode name = do
        input <- maybe (fail ("missing shipped lowering input " <> Text.unpack name)) pure (lookup name inputs)
        value <- freezeText suite (encodeRaw input) >>= either (fail . show) pure
        either (fail . show) pure (decodeRoot value)
  root <- decode "cpu-linked"
  subject <- case [value | app <- Spec.rootApps root, need <- NonEmpty.toList (Spec.appNeeds app)
                         , Spec.needCapability need == InferenceEngine
                         , Just value <- [Spec.applicationNeed app (Spec.needName need)]] of
    [value] -> pure value
    _ -> fail "expected exactly one inference binding subject in the shipped input"
  emptyCatalog <- either (fail . show) pure (mergeExtensions ([] :: [Linked.ConcreteSpec]))
  let binding result = case result of
        Right proof -> Text.intercalate ":" [Linked.bindingIssuer proof, Linked.bindingApplication proof, Linked.bindingNeed proof]
        Left refusal@(Linked.UnboundApplicationNeed app need capability) ->
          Text.intercalate ":" [Linked.linkRefusalTag refusal, app, need, declaredCapabilityName capability]
        Left refusal -> Linked.linkRefusalTag refusal
  writeRows suite "linked-extensions.tsv" (pairRows
    [ ("unlinked-extension", binding (Linked.proveLinkedBinding subject), binding (Linked.proveBinding subject emptyCatalog)) ])

-- | LTD-DSL-007: each evasion is refused with its exact location and node; its twin is accepted.
extensionAstSection' :: FilePath -> IO ()
extensionAstSection' suite = do
  let verdict name = case lookup name extensionInputs of
        Nothing -> "absent"
        Just source -> case checkExtensionSource "Contribution.hs" source of
          Accepted _ -> "accepted"
          Rejected violations -> Text.intercalate "|" (map renderAstViolation (NonEmpty.toList violations))
  writeRows suite "extension-ast.tsv" (pairRows
    [ (case_, verdict twin, verdict evasion)
    | (case_, twin, evasion) <-
      [ ("qualified-forbidden-name", "qualified-alias-twin", "qualified-alias")
      , ("forbidden-reexport", "explicit-export-twin", "forbidden-reexport")
      , ("template-haskell-splice", "template-free-twin", "template-splice")
      , ("cpp-definition", "cpp-free-twin", "cpp-guarded")
      , ("foreign-import", "foreign-free-twin", "foreign-import")
      , ("string-built-name", "string-data-twin", "string-built-identifier")
      , ("comment-split-token", "comment-split-pure-twin", "comment-split-type")
      , ("raw-io", "local-pure-name", "reserved-local-shadow")
      , ("unsafe-call", "string-data-twin", "read-method")
      , ("orphan-instance", "local-instance", "orphan-instance")
      , ("unsanctioned-import", "qualified-safe", "unbounded-import") ] ])

-- | LTD-DSL-008: attestation is the only scope introduction and re-entry is audited.
attestedScopeSection :: FilePath -> IO ()
attestedScopeSection suite = do
  let probes = suite </> "scope-clients"
  createDirectoryIfMissing True probes
  writeProbe probes "text-minted-scope" "scope-text-factory" closedApiInputs
  writeProbe probes "claimed-identity" "claimed-identity" closedApiInputs
  writeProbe probes "scope-coercion" "request-scope" conformanceRoleInputs
  identityA <- either (fail . show) pure (fixtureIdentityText "tenant-a" "subject-a")
  identityOther <- either (fail . show) pure (fixtureIdentityText "tenant-b" "subject-a")
  let reenterAs other = Scope.attest (Scope.principalAttestation identityA) (\scope ->
        let saved = Scope.persist scope "artifact" (Scope.scoped scope ("payload" :: Text))
        in case Scope.attest (Scope.principalAttestation other) (\next -> either (Text.pack . show) (("accepted:" <>) . Scope.scopedValue) (Scope.reenter next saved)) of
             Left problem -> Text.pack (show problem)
             Right value -> value)
  same <- either (fail . show) pure (reenterAs identityA)
  otherTenant <- either (fail . show) pure (reenterAs identityOther)
  (_, provisioned, attested) <- inferenceRenderInputs suite
  writeRows suite "attested-scope.tsv" (pairRows
    [ ("foreign-tenant-reentry", same, otherTenant)
    , ("missing-scope-label", renderScopeOutcome provisioned (scopeAuthorities attested), renderScopeOutcome provisioned Map.empty)
    ])
 where
  writeProbe directory name key inputs = case [(legal, illegal) | (input, legal, illegal) <- inputs, input == key] of
    [(legal, illegal)] -> do
      TextIO.writeFile (directory </> name <> "-legal.hs") legal
      TextIO.writeFile (directory </> name <> "-illegal.hs") illegal
    _ -> fail ("expected exactly one shipped scope client pair for " <> Text.unpack key)
