-- Grounded in treasurx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def treasurx_gateUnitCostWei : Nat := 100000
def treasurx_gateMaxCap : Nat := 10000
def treasurx_gateDecimals : Nat := 18
inductive TreasurxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
