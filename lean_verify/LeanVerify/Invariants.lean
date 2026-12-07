import LeanVerify.Transitions
namespace LeanVerify
def hircus_fault_tolerant_nodeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hircus_fault_tolerant_nodeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
