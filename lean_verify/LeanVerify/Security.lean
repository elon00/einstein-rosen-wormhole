import LeanVerify.Invariants
namespace LeanVerify
theorem einstein_rosen_wormhole_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : einstein_rosen_wormholeMint st amt val = none := by
  simp [einstein_rosen_wormholeMint, hLock]

theorem einstein_rosen_wormhole_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * einstein_rosen_wormholeUnitCostWei) : einstein_rosen_wormholeMint st amt val = none := by
  unfold einstein_rosen_wormholeMint
  simp [Nat.not_le_of_lt hUnder]

theorem einstein_rosen_wormhole_zero_owner_rejected (st : ContractState) :
    einstein_rosen_wormholeAcceptOwner st 0 = none := by
  simp [einstein_rosen_wormholeAcceptOwner]
end LeanVerify
