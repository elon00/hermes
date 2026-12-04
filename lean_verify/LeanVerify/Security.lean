import LeanVerify.Invariants
namespace LeanVerify
theorem hermes_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hermesMint st amt val = none := by
  simp [hermesMint, hLock]

theorem hermes_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hermesUnitCostWei) : hermesMint st amt val = none := by
  unfold hermesMint
  simp [Nat.not_le_of_lt hUnder]

theorem hermes_zero_owner_rejected (st : ContractState) :
    hermesAcceptOwner st 0 = none := by
  simp [hermesAcceptOwner]
end LeanVerify
