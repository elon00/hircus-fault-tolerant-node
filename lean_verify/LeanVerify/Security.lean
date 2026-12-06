import LeanVerify.Invariants
namespace LeanVerify
theorem hircus_fault_tolerant_node_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hircus_fault_tolerant_nodeMint st amt val = none := by
  simp [hircus_fault_tolerant_nodeMint, hLock]

theorem hircus_fault_tolerant_node_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hircus_fault_tolerant_nodeUnitCostWei) : hircus_fault_tolerant_nodeMint st amt val = none := by
  unfold hircus_fault_tolerant_nodeMint
  simp [Nat.not_le_of_lt hUnder]

theorem hircus_fault_tolerant_node_zero_owner_rejected (st : ContractState) :
    hircus_fault_tolerant_nodeAcceptOwner st 0 = none := by
  simp [hircus_fault_tolerant_nodeAcceptOwner]
end LeanVerify
