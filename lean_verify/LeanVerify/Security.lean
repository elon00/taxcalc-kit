import LeanVerify.Invariants
namespace LeanVerify
theorem taxcalc_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : taxcalc_kitMint st amt val = none := by
  simp [taxcalc_kitMint, hLock]

theorem taxcalc_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * taxcalc_kitUnitCostWei) : taxcalc_kitMint st amt val = none := by
  unfold taxcalc_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem taxcalc_kit_zero_owner_rejected (st : ContractState) :
    taxcalc_kitAcceptOwner st 0 = none := by
  simp [taxcalc_kitAcceptOwner]
end LeanVerify
