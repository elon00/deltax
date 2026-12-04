import LeanVerify.Transitions
namespace LeanVerify
def deltaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= deltaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
