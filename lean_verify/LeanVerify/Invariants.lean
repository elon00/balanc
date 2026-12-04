import LeanVerify.Transitions
namespace LeanVerify
def balancSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= balancMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
