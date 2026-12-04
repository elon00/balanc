import LeanVerify.Invariants
namespace LeanVerify
theorem balanc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : balancMint st amt val = none := by
  simp [balancMint, hLock]

theorem balanc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * balancUnitCostWei) : balancMint st amt val = none := by
  unfold balancMint
  simp [Nat.not_le_of_lt hUnder]

theorem balanc_zero_owner_rejected (st : ContractState) :
    balancAcceptOwner st 0 = none := by
  simp [balancAcceptOwner]
end LeanVerify
