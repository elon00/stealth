import LeanVerify.Invariants
namespace LeanVerify
theorem stealth_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stealthMint st amt val = none := by
  simp [stealthMint, hLock]

theorem stealth_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stealthUnitCostWei) : stealthMint st amt val = none := by
  unfold stealthMint
  simp [Nat.not_le_of_lt hUnder]

theorem stealth_zero_owner_rejected (st : ContractState) :
    stealthAcceptOwner st 0 = none := by
  simp [stealthAcceptOwner]
end LeanVerify
