import LeanVerify.Transitions
namespace LeanVerify
def healSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= healMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
