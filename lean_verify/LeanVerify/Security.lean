import LeanVerify.Invariants
namespace LeanVerify
theorem deltax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : deltaxMint st amt val = none := by
  simp [deltaxMint, hLock]

theorem deltax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * deltaxUnitCostWei) : deltaxMint st amt val = none := by
  unfold deltaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem deltax_zero_owner_rejected (st : ContractState) :
    deltaxAcceptOwner st 0 = none := by
  simp [deltaxAcceptOwner]
end LeanVerify
