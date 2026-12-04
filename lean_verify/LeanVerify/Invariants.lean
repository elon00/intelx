import LeanVerify.Transitions
namespace LeanVerify
def intelxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= intelxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
