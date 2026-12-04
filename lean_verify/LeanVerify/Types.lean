-- Grounded in echidnax (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def echidnaxUnitCostWei : Nat := 100000
def echidnaxMaxCap : Nat := 10000
def echidnaxDecimals : Nat := 18
inductive EchidnaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
