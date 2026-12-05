import LeanVerify.Invariants
namespace LeanVerify
theorem plonky_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : plonky_lensMint st amt val = none := by
  simp [plonky_lensMint, hLock]

theorem plonky_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * plonky_lensUnitCostWei) : plonky_lensMint st amt val = none := by
  unfold plonky_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem plonky_lens_zero_owner_rejected (st : ContractState) :
    plonky_lensAcceptOwner st 0 = none := by
  simp [plonky_lensAcceptOwner]
end LeanVerify
