{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DeriveGeneric #-}

-- | Data shared by the fit fold and the public capacity constructors.
module Amoebius.Capacity.Types.Internal
  ( AvailableCapacity (..)
  , Axis (..)
  , Demand (..)
  , Headroom (..)
  , Overcommit (..)
  , ResourceEnvelope (..)
  ) where

import Amoebius.Capacity.Vector (ResourceVector)
import Control.DeepSeq (NFData)
import Data.Text (Text)
import GHC.Generics (Generic)
import Numeric.Natural (Natural)

data Axis
  = CpuAxis
  | MemoryAxis
  | EphemeralStorageAxis
  | PodSlotsAxis
  | CsiAttachmentsAxis Text
  | InstanceCountAxis
  | VcpuQuotaAxis
  | ClassMaximumAxis Text
  deriving stock (Eq, Generic, Ord, Show)
  deriving anyclass (NFData)

newtype Demand = Demand {demandResources :: ResourceVector}
  deriving stock (Eq, Generic, Ord, Show)
  deriving anyclass (NFData)

newtype AvailableCapacity = AvailableCapacity {availableResources :: ResourceVector}
  deriving stock (Eq, Generic, Ord, Show)
  deriving anyclass (NFData)

newtype Headroom = Headroom {headroomResources :: ResourceVector}
  deriving stock (Eq, Generic, Ord, Show)
  deriving anyclass (NFData)

data Overcommit = Overcommit
  { overcommitAxis :: Axis
  , overcommitRequired :: Natural
  , overcommitAvailable :: Natural
  }
  deriving stock (Eq, Generic, Ord, Show)
  deriving anyclass (NFData)

data ResourceEnvelope = ResourceEnvelope
  { envelopeRequests :: ResourceVector
  , envelopeLimits :: ResourceVector
  , envelopeHeadroom :: ResourceVector
  }
  deriving stock (Eq, Generic, Ord, Show)
  deriving anyclass (NFData)
