import LeanVerify.Transitions
namespace LeanVerify
def solidusSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solidusMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
