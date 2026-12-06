-- Grounded in seergate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def seergate_gateUnitCostWei : Nat := 100000
def seergate_gateMaxCap : Nat := 10000
def seergate_gateDecimals : Nat := 18
inductive SeergateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
