import LeanVerify.Invariants
namespace LeanVerify
theorem heal_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : healMint st amt val = none := by
  simp [healMint, hLock]

theorem heal_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * healUnitCostWei) : healMint st amt val = none := by
  unfold healMint
  simp [Nat.not_le_of_lt hUnder]

theorem heal_zero_owner_rejected (st : ContractState) :
    healAcceptOwner st 0 = none := by
  simp [healAcceptOwner]
end LeanVerify
