import LeanVerify.Transitions
namespace LeanVerify
def mempoolx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mempoolx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
