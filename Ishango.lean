import Lean

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace Ishango

def T (v : Int × Int) : Int × Int := (v.1 + 2*v.2, v.1 + v.2)
def P (v : Int × Int) : Int × Int := (3*v.1 + 4*v.2, 2*v.1 + 3*v.2)
def Q (v : Int × Int) : Int := v.1*v.1 - 2*v.2*v.2
def seed : Nat × Nat := (3,2)
def m20 : Nat := 2*seed.2*(seed.1+seed.2)
def m30 : Nat := 2*seed.1*(seed.1+seed.2)
def m60 : Nat := Nat.lcm m20 m30
def M (x y : Nat) : List Nat := [x,2*x,2*y,4*y,2*(x+y),x+y,x+y,x+2*y]
def K (x y : Nat) : List Nat := [2*(x*x+1),2*x,2*x*x,2*x,2*(x*x+1),2*y*y]
def W : List Nat := (List.range (m20+2-seed.1^2)).map (fun n => n+seed.1^2)
def G : List Nat := W.filter (fun n => Nat.gcd n m30 == 1)
def Dsorted : List Nat := W.filter (fun n => n*n % m20 == 1)
-- Fixed ordering convention from the accepted transcription.
def D : List Nat :=
  match Dsorted with
  | [a,b,c,d] => [b,d,c,a]
  | _ => []
def total (xs : List Nat) : Nat := xs.foldl (· + ·) 0

theorem seed_certificate : Q (3,2) = 1 ∧ T (1,0) = (1,1) ∧ T (1,1) = (3,2) ∧ T (3,2) = (7,5) := by decide

theorem registers : M 3 2 = [3,6,4,8,10,5,5,7] ∧ G = [11,13,17,19] ∧ Dsorted = [9,11,19,21] ∧ K 3 2 = [20,6,18,6,20,8] := by decide

theorem D_exact : Dsorted = [9,11,19,21] ∧ D = [11,21,19,9] := by decide

theorem moduli : m20 = 20 ∧ m30 = 30 ∧ m60 = 60 ∧ Nat.gcd (11+19) (13+17) = m30 ∧ Nat.gcd (11+9) (21+19) = m20 := by decide

theorem totals : total (M 3 2) = 48 ∧ total G = 60 ∧ total D = 60 ∧ total (K 3 2) = 78 ∧ total (M 3 2 ++ G ++ D ++ K 3 2) = 246 ∧ (M 3 2 ++ G ++ D ++ K 3 2).length = 22 := by decide

theorem cross_checks : 20+20+8 = total (M 3 2) ∧ 6+18+6 = m30 ∧ 20+6+6+20+8 = m60 ∧ (3*3-1)/(2*2) = (2 : Nat) := by decide

def step (m : Nat) (v : Nat × Nat) : Nat × Nat := ((3*v.1+4*v.2)%m,(2*v.1+3*v.2)%m)
def orbit (m : Nat) : Nat → Nat × Nat
  | 0 => (1,0)
  | n+1 => step m (orbit m n)
def exactPeriod (m k : Nat) : Bool := (orbit m k == (1,0)) && (List.range k).all (fun n => n == 0 || orbit m n != (1,0))
theorem periods : exactPeriod 20 6 = true ∧ exactPeriod 30 12 = true ∧ exactPeriod 60 12 = true ∧ exactPeriod 300 60 = true := by decide

-- Matrix order: test both columns, not just the first column.
def orbitFrom (m : Nat) (v : Nat × Nat) : Nat → Nat × Nat
  | 0 => v
  | n+1 => step m (orbitFrom m v n)
def returns (m n : Nat) : Bool :=
  (orbitFrom m (1,0) n == (1,0)) && (orbitFrom m (0,1) n == (0,1))
def matrixOrder (m k : Nat) : Bool :=
  returns m k && (List.range k).all (fun n => n == 0 || !returns m n)
theorem matrix_periods : matrixOrder 20 6 = true ∧ matrixOrder 30 12 = true ∧ matrixOrder 60 12 = true ∧ matrixOrder 300 60 = true := by decide

def pell : Nat → Nat × Nat
  | 0 => (1,0)
  | n+1 => let v := pell n; (3*v.1+4*v.2,2*v.1+3*v.2)
def closureMod (n : Nat) : Nat := Nat.gcd ((pell n).1-1) (pell n).2
theorem calendar_bridge : closureMod 6 = 140 ∧ closureMod 12 = 27720 ∧ 140 % 20 = 0 ∧ 27720 % 30 = 0 ∧ 27720 % 60 = 0 ∧ matrixOrder 140 6 = true ∧ matrixOrder 27720 12 = true := by decide

def channel (n : Nat) : Nat :=
  (if n % 2 == 0 then 4 else 0) + (if n % 3 == 0 then 2 else 0) + (if n % 5 == 0 then 1 else 0)
def channelCounts : List Nat := (List.range 8).map (fun c => ((List.range 30).filter (fun n => channel n == c)).length)
theorem channels : channelCounts = [8,2,4,1,8,2,4,1] ∧ G.all (fun n => channel n == 0) = true := by decide

end Ishango
