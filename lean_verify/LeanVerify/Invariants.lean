import LeanVerify.Transitions
namespace LeanVerify
def michel_mayor_aiCurvePrice (supply : Nat) : Nat :=
  michel_mayor_aiInitialPrice + michel_mayor_aiSlope * supply
end LeanVerify
