-- Grounded in privkyc-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def privkyc_gateUnitCostWei : Nat := 100000
def privkyc_gateMaxCap : Nat := 10000
def privkyc_gateDecimals : Nat := 18
inductive PrivkycGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
