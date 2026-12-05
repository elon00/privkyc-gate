import LeanVerify.Transitions
namespace LeanVerify
def privkyc_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= privkyc_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
