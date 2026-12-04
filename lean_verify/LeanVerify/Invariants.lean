import LeanVerify.Transitions
namespace LeanVerify
def boulevSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= boulevMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
