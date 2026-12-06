import LeanVerify.Transitions
namespace LeanVerify
def vulture_liquidator_botSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vulture_liquidator_botMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
