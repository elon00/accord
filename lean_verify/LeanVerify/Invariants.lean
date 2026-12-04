import LeanVerify.Transitions
namespace LeanVerify
def accordSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= accordMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
