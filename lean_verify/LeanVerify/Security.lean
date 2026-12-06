import LeanVerify.Invariants
namespace LeanVerify
theorem spintronic_mram_register_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spintronic_mram_registerMint st amt val = none := by
  simp [spintronic_mram_registerMint, hLock]

theorem spintronic_mram_register_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spintronic_mram_registerUnitCostWei) : spintronic_mram_registerMint st amt val = none := by
  unfold spintronic_mram_registerMint
  simp [Nat.not_le_of_lt hUnder]

theorem spintronic_mram_register_zero_owner_rejected (st : ContractState) :
    spintronic_mram_registerAcceptOwner st 0 = none := by
  simp [spintronic_mram_registerAcceptOwner]
end LeanVerify
