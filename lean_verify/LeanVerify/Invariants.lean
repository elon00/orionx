import LeanVerify.Transitions
namespace LeanVerify
def orionxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= orionxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
