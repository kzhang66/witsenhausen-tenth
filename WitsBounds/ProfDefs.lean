module

public import WitsBounds.LBModel

@[expose] public section

/- AI-assisted. Weights and risk-profile ratios in the original noise coordinates. -/
namespace Four.Profile
open Real MeasureTheory
noncomputable section

def weight (z : ℝ) : ℝ :=
  if |z| < 3/2 then 1/10 else if |z| < 2 then 65/100 else
  if |z| < 9/4 then 9/10 else if |z| < 5/2 then 97/100 else
  if |z| < 29/10 then 996/1000 else 1

def tilt (d z : ℝ) := Real.exp (d*z-d^2/2)
def ratio (d z : ℝ) := (tilt d z-1)^2/(tilt d z-d*z-weight z)
def loss (d z : ℝ) := noise z * ratio d z
def binary (r y : ℝ) := r^2*noise (r/2)*Real.exp (-(y^2)/2)/Real.cosh (r*y/2)
end
end Four.Profile
