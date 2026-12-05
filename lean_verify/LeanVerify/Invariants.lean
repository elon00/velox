import LeanVerify.Transitions
namespace LeanVerify
def veloxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veloxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
