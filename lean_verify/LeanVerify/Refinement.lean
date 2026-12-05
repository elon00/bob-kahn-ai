import LeanVerify.Correctness
namespace LeanVerify
def bob_kahn_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (bob_kahn_aiDisburse bob_kahn_aiInitReserve 7 200).isSome = true := by decide
example : bob_kahn_aiDisburse bob_kahn_aiInitReserve 9 200 = none := by decide
example : bob_kahn_aiDisburse bob_kahn_aiInitReserve 7 600 = none := by decide
end LeanVerify
