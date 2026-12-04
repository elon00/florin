import LeanVerify.Transitions
namespace LeanVerify
def florinSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= florinMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
