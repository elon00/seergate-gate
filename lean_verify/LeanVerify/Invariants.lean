import LeanVerify.Transitions
namespace LeanVerify
def seergate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= seergate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
