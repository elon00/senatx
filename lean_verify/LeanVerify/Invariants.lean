import LeanVerify.Transitions
namespace LeanVerify
def senatxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= senatxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
