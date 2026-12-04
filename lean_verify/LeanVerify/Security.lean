import LeanVerify.Invariants
namespace LeanVerify
theorem cortex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cortexMint st amt val = none := by
  simp [cortexMint, hLock]

theorem cortex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cortexUnitCostWei) : cortexMint st amt val = none := by
  unfold cortexMint
  simp [Nat.not_le_of_lt hUnder]

theorem cortex_zero_owner_rejected (st : ContractState) :
    cortexAcceptOwner st 0 = none := by
  simp [cortexAcceptOwner]
end LeanVerify
