import LeanVerify.Transitions
namespace LeanVerify
def rhenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rhenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
