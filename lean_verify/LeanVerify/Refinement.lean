import LeanVerify.Correctness
namespace LeanVerify
def mempoolx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mempoolx_lensMint mempoolx_lensInit 2 (2 * mempoolx_lensUnitCostWei)).isSome = true := by decide
example : mempoolx_lensMint { mempoolx_lensInit with locked := 2 } 1 mempoolx_lensUnitCostWei = none := by decide
example : mempoolx_lensAcceptOwner mempoolx_lensInit 0 = none := by decide
end LeanVerify
