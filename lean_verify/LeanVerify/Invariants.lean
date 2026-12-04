import LeanVerify.Transitions
namespace LeanVerify
def pqc_projectSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pqc_projectMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
