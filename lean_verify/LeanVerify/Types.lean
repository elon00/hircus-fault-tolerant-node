-- Grounded in hircus-fault-tolerant-node (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hircus_fault_tolerant_nodeUnitCostWei : Nat := 100000
def hircus_fault_tolerant_nodeMaxCap : Nat := 10000
def hircus_fault_tolerant_nodeDecimals : Nat := 18
inductive HircusFaultTolerantNodeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
