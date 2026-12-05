-- Grounded in namex-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def namex_kitUnitCostWei : Nat := 100000
def namex_kitMaxCap : Nat := 10000
def namex_kitDecimals : Nat := 18
inductive NamexKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
