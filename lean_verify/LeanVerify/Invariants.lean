import LeanVerify.Transitions
namespace LeanVerify
def cortexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cortexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
