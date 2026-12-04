import LeanVerify.Invariants
namespace LeanVerify
theorem velox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veloxMint st amt val = none := by
  simp [veloxMint, hLock]

theorem velox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veloxUnitCostWei) : veloxMint st amt val = none := by
  unfold veloxMint
  simp [Nat.not_le_of_lt hUnder]

theorem velox_zero_owner_rejected (st : ContractState) :
    veloxAcceptOwner st 0 = none := by
  simp [veloxAcceptOwner]
end LeanVerify
