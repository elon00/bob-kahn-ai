import LeanVerify.Transitions
namespace LeanVerify
def bob_kahn_aiCurvePrice (supply : Nat) : Nat :=
  bob_kahn_aiInitialPrice + bob_kahn_aiSlope * supply
end LeanVerify
