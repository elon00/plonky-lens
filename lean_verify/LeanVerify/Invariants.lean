import LeanVerify.Transitions
namespace LeanVerify
def plonky_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= plonky_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
