import LeanVerify.Invariants
namespace LeanVerify
theorem qton_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qtonMint st amt val = none := by
  simp [qtonMint, hLock]

theorem qton_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qtonUnitCostWei) : qtonMint st amt val = none := by
  unfold qtonMint
  simp [Nat.not_le_of_lt hUnder]

theorem qton_zero_owner_rejected (st : ContractState) :
    qtonAcceptOwner st 0 = none := by
  simp [qtonAcceptOwner]
end LeanVerify
