import LeanVerify.Invariants
namespace LeanVerify
theorem intelx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : intelxMint st amt val = none := by
  simp [intelxMint, hLock]

theorem intelx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * intelxUnitCostWei) : intelxMint st amt val = none := by
  unfold intelxMint
  simp [Nat.not_le_of_lt hUnder]

theorem intelx_zero_owner_rejected (st : ContractState) :
    intelxAcceptOwner st 0 = none := by
  simp [intelxAcceptOwner]
end LeanVerify
