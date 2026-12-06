import LeanVerify.Correctness
namespace LeanVerify
def einstein_rosen_wormholeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (einstein_rosen_wormholeMint einstein_rosen_wormholeInit 2 (2 * einstein_rosen_wormholeUnitCostWei)).isSome = true := by decide
example : einstein_rosen_wormholeMint { einstein_rosen_wormholeInit with locked := 2 } 1 einstein_rosen_wormholeUnitCostWei = none := by decide
example : einstein_rosen_wormholeAcceptOwner einstein_rosen_wormholeInit 0 = none := by decide
end LeanVerify
