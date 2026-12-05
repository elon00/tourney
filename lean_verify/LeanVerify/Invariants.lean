import LeanVerify.Transitions
namespace LeanVerify
def tourneySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tourneyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
