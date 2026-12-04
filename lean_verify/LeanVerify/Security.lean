import LeanVerify.Invariants
namespace LeanVerify
theorem tourney_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tourneyMint st amt val = none := by
  simp [tourneyMint, hLock]

theorem tourney_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tourneyUnitCostWei) : tourneyMint st amt val = none := by
  unfold tourneyMint
  simp [Nat.not_le_of_lt hUnder]

theorem tourney_zero_owner_rejected (st : ContractState) :
    tourneyAcceptOwner st 0 = none := by
  simp [tourneyAcceptOwner]
end LeanVerify
