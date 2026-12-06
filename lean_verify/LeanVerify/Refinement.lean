import LeanVerify.Correctness
namespace LeanVerify
def taxcalc_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (taxcalc_kitMint taxcalc_kitInit 2 (2 * taxcalc_kitUnitCostWei)).isSome = true := by decide
example : taxcalc_kitMint { taxcalc_kitInit with locked := 2 } 1 taxcalc_kitUnitCostWei = none := by decide
example : taxcalc_kitAcceptOwner taxcalc_kitInit 0 = none := by decide
end LeanVerify
