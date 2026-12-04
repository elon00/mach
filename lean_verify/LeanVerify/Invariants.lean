import LeanVerify.Transitions
namespace LeanVerify
def machSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= machMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
