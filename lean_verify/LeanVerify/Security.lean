import LeanVerify.Invariants
namespace LeanVerify
theorem wormx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wormxMint st amt val = none := by
  simp [wormxMint, hLock]

theorem wormx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wormxUnitCostWei) : wormxMint st amt val = none := by
  unfold wormxMint
  simp [Nat.not_le_of_lt hUnder]

theorem wormx_zero_owner_rejected (st : ContractState) :
    wormxAcceptOwner st 0 = none := by
  simp [wormxAcceptOwner]
end LeanVerify
