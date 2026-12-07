import LeanVerify.Correctness
namespace LeanVerify
def hircus_fault_tolerant_nodeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hircus_fault_tolerant_nodeMint hircus_fault_tolerant_nodeInit 2 (2 * hircus_fault_tolerant_nodeUnitCostWei)).isSome = true := by decide
example : hircus_fault_tolerant_nodeMint { hircus_fault_tolerant_nodeInit with locked := 2 } 1 hircus_fault_tolerant_nodeUnitCostWei = none := by decide
example : hircus_fault_tolerant_nodeAcceptOwner hircus_fault_tolerant_nodeInit 0 = none := by decide
end LeanVerify
