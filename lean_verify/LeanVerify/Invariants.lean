import LeanVerify.Transitions
namespace LeanVerify
def charles_darwin_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= charles_darwin_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
