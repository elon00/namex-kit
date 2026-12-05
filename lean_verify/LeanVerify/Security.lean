import LeanVerify.Invariants
namespace LeanVerify
theorem namex_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : namex_kitMint st amt val = none := by
  simp [namex_kitMint, hLock]

theorem namex_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * namex_kitUnitCostWei) : namex_kitMint st amt val = none := by
  unfold namex_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem namex_kit_zero_owner_rejected (st : ContractState) :
    namex_kitAcceptOwner st 0 = none := by
  simp [namex_kitAcceptOwner]
end LeanVerify
