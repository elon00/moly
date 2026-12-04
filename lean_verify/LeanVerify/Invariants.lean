import LeanVerify.Transitions
namespace LeanVerify
def molySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= molyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
