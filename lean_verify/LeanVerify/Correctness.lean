import LeanVerify.Security
namespace LeanVerify
theorem hircus_fault_tolerant_node_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hircus_fault_tolerant_nodeMint st amt val = some st') :
    st'.totalSupply <= hircus_fault_tolerant_nodeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hircus_fault_tolerant_nodeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hircus_fault_tolerant_node_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hircus_fault_tolerant_nodeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hircus_fault_tolerant_nodeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
