import LeanVerify.Invariants
namespace LeanVerify
theorem mempoolx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mempoolx_lensMint st amt val = none := by
  simp [mempoolx_lensMint, hLock]

theorem mempoolx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mempoolx_lensUnitCostWei) : mempoolx_lensMint st amt val = none := by
  unfold mempoolx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem mempoolx_lens_zero_owner_rejected (st : ContractState) :
    mempoolx_lensAcceptOwner st 0 = none := by
  simp [mempoolx_lensAcceptOwner]
end LeanVerify
