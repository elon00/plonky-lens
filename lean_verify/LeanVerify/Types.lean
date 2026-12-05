-- Grounded in plonky-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def plonky_lensUnitCostWei : Nat := 100000
def plonky_lensMaxCap : Nat := 10000
def plonky_lensDecimals : Nat := 18
inductive PlonkyLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
