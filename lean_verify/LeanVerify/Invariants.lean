import LeanVerify.Transitions
namespace LeanVerify
def wormxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wormxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
