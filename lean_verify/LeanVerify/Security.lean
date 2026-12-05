import LeanVerify.Invariants
namespace LeanVerify
theorem charles_darwin_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : charles_darwin_aiMint st amt val = none := by
  simp [charles_darwin_aiMint, hLock]

theorem charles_darwin_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * charles_darwin_aiUnitCostWei) : charles_darwin_aiMint st amt val = none := by
  unfold charles_darwin_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem charles_darwin_ai_zero_owner_rejected (st : ContractState) :
    charles_darwin_aiAcceptOwner st 0 = none := by
  simp [charles_darwin_aiAcceptOwner]
end LeanVerify
