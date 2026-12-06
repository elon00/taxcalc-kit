-- Grounded in taxcalc-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def taxcalc_kitUnitCostWei : Nat := 100000
def taxcalc_kitMaxCap : Nat := 10000
def taxcalc_kitDecimals : Nat := 18
inductive TaxcalcKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
