import LeanVerify.Invariants
namespace LeanVerify
theorem moly_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : molyMint st amt val = none := by
  simp [molyMint, hLock]

theorem moly_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * molyUnitCostWei) : molyMint st amt val = none := by
  unfold molyMint
  simp [Nat.not_le_of_lt hUnder]

theorem moly_zero_owner_rejected (st : ContractState) :
    molyAcceptOwner st 0 = none := by
  simp [molyAcceptOwner]
end LeanVerify
