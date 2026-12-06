import LeanVerify.Transitions
namespace LeanVerify
def taxcalc_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= taxcalc_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
