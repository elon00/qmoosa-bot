import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_botSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_botMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
