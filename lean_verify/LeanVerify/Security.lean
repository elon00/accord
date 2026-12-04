import LeanVerify.Invariants
namespace LeanVerify
theorem accord_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : accordMint st amt val = none := by
  simp [accordMint, hLock]

theorem accord_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * accordUnitCostWei) : accordMint st amt val = none := by
  unfold accordMint
  simp [Nat.not_le_of_lt hUnder]

theorem accord_zero_owner_rejected (st : ContractState) :
    accordAcceptOwner st 0 = none := by
  simp [accordAcceptOwner]
end LeanVerify
