-- Grounded in einstein-rosen-wormhole (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def einstein_rosen_wormholeUnitCostWei : Nat := 100000
def einstein_rosen_wormholeMaxCap : Nat := 10000
def einstein_rosen_wormholeDecimals : Nat := 18
inductive EinsteinRosenWormholeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
