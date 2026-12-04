import LeanVerify.Invariants
namespace LeanVerify
theorem rhen_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rhenMint st amt val = none := by
  simp [rhenMint, hLock]

theorem rhen_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rhenUnitCostWei) : rhenMint st amt val = none := by
  unfold rhenMint
  simp [Nat.not_le_of_lt hUnder]

theorem rhen_zero_owner_rejected (st : ContractState) :
    rhenAcceptOwner st 0 = none := by
  simp [rhenAcceptOwner]
end LeanVerify
