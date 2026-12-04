import LeanVerify.Invariants
namespace LeanVerify
theorem boulev_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : boulevMint st amt val = none := by
  simp [boulevMint, hLock]

theorem boulev_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * boulevUnitCostWei) : boulevMint st amt val = none := by
  unfold boulevMint
  simp [Nat.not_le_of_lt hUnder]

theorem boulev_zero_owner_rejected (st : ContractState) :
    boulevAcceptOwner st 0 = none := by
  simp [boulevAcceptOwner]
end LeanVerify
