import LeanVerify.Invariants
namespace LeanVerify
theorem florin_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : florinMint st amt val = none := by
  simp [florinMint, hLock]

theorem florin_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * florinUnitCostWei) : florinMint st amt val = none := by
  unfold florinMint
  simp [Nat.not_le_of_lt hUnder]

theorem florin_zero_owner_rejected (st : ContractState) :
    florinAcceptOwner st 0 = none := by
  simp [florinAcceptOwner]
end LeanVerify
