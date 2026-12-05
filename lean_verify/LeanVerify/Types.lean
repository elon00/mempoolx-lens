-- Grounded in mempoolx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mempoolx_lensUnitCostWei : Nat := 100000
def mempoolx_lensMaxCap : Nat := 10000
def mempoolx_lensDecimals : Nat := 18
inductive MempoolxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
