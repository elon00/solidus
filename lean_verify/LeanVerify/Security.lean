import LeanVerify.Invariants
namespace LeanVerify
theorem solidus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solidusMint st amt val = none := by
  simp [solidusMint, hLock]

theorem solidus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solidusUnitCostWei) : solidusMint st amt val = none := by
  unfold solidusMint
  simp [Nat.not_le_of_lt hUnder]

theorem solidus_zero_owner_rejected (st : ContractState) :
    solidusAcceptOwner st 0 = none := by
  simp [solidusAcceptOwner]
end LeanVerify
