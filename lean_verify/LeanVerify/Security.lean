import LeanVerify.Invariants
namespace LeanVerify
theorem purkinje_pattern_arbiter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : purkinje_pattern_arbiterMint st amt val = none := by
  simp [purkinje_pattern_arbiterMint, hLock]

theorem purkinje_pattern_arbiter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * purkinje_pattern_arbiterUnitCostWei) : purkinje_pattern_arbiterMint st amt val = none := by
  unfold purkinje_pattern_arbiterMint
  simp [Nat.not_le_of_lt hUnder]

theorem purkinje_pattern_arbiter_zero_owner_rejected (st : ContractState) :
    purkinje_pattern_arbiterAcceptOwner st 0 = none := by
  simp [purkinje_pattern_arbiterAcceptOwner]
end LeanVerify
