import ConLecheX86.M4a.Env
import ConLecheX86.Prove.Store.Views

open Kraken.X64

open ConLecheX86.Model ConLecheX86.Prove.Store

namespace ConLecheX86.Prove.View

/-- The three names of the `Nat` basis. -/
def natWk : List WkN := [.natName, .natZeroName, .natSuccName]

/-- The nine further names of a byte array literal. -/
def byteWk : List WkN :=
  [.byteArrayName, .byteArrayMkName, .arrayName, .arrayMkName, .uint8Name, .uint8OfNatName, .listName, .listNilName,
    .listConsName]

/-- The three further names of a string literal. -/
def strWk : List WkN := [.stringName, .stringOfByteArrayName, .charOfNatName]

/-- Every name of `ks` is found in the table (no overlay), its handle read from `fe.wk`. -/
def foundBaseWk (st : Store) (fe : EnvV) (ks : List WkN) : Bool :=
  ks.all fun k => (fe.base.findH st (fe.wk.get k)).isSome

/-- Upper 32 bits of `S_LIT_RES` (`708(%r14)`): bit `i` (`0..6`) is set iff the corresponding
`natOpNames` entry (`Nat.pred`..`Nat.ble`) is marked uncertified in `E.natUncert`, bits
`7..31` (i.e. `39..63` of `lr`) are zero, and `E.natUncert` only contains names from `natOpNames`. -/
def NatUncertOK (E : EnvT) (lr : BitVec 64) : Prop :=
  lr.getLsbD 32 = E.natUncert.contains ConLeche.natPredName ∧
  lr.getLsbD 33 = E.natUncert.contains ConLeche.natAddName ∧
  lr.getLsbD 34 = E.natUncert.contains ConLeche.natSubName ∧
  lr.getLsbD 35 = E.natUncert.contains ConLeche.natMulName ∧
  lr.getLsbD 36 = E.natUncert.contains ConLeche.natPowName ∧
  lr.getLsbD 37 = E.natUncert.contains ConLeche.natBeqName ∧
  lr.getLsbD 38 = E.natUncert.contains ConLeche.natBleName ∧
  (∀ i, 39 ≤ i → i < 64 → lr.getLsbD i = false) ∧
  (∀ c ∈ E.natUncert, c ∈ ConLeche.natOpNames)

/-- Set bit `32 + bit` in the 64-bit `S_LIT_RES` word (`orl (1 <<< bit), 708(%r14)`). -/
def setNatUncertBit (lr : BitVec 64) (bit : Nat) : BitVec 64 :=
  lr ||| (1#64 <<< (32 + bit))

theorem NatUncertOK.empty : NatUncertOK EnvT.empty 0#64 := by
  simp [NatUncertOK, EnvT.empty]

theorem NatUncertOK.of_natUncert {E E' : EnvT} {lr : BitVec 64} (h : E'.natUncert = E.natUncert)
    (hnu : NatUncertOK E lr) : NatUncertOK E' lr := by
  unfold NatUncertOK at hnu ⊢
  rw [h]; exact hnu

theorem NatUncertOK.of_upper {E : EnvT} {lr lr' : BitVec 64}
    (h : ∀ i, 32 ≤ i → i < 64 → lr'.getLsbD i = lr.getLsbD i) (hnu : NatUncertOK E lr) :
    NatUncertOK E lr' := by
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, hhi, hsub⟩ := hnu
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, hsub⟩
  · rw [h 32 (by decide) (by decide)]; exact h0
  · rw [h 33 (by decide) (by decide)]; exact h1
  · rw [h 34 (by decide) (by decide)]; exact h2
  · rw [h 35 (by decide) (by decide)]; exact h3
  · rw [h 36 (by decide) (by decide)]; exact h4
  · rw [h 37 (by decide) (by decide)]; exact h5
  · rw [h 38 (by decide) (by decide)]; exact h6
  · intro i hi1 hi2; rw [h i (by lia) hi2]; exact hhi i hi1 hi2

theorem NatUncertOK.contains_false_of_not_mem {E : EnvT} {lr : BitVec 64} (hnu : NatUncertOK E lr)
    {c : ConLeche.Name} (hnot : c ∉ ConLeche.natOpNames) : E.natUncert.contains c = false := by
  cases hc : E.natUncert.contains c with
  | false => rfl
  | true =>
    exfalso
    exact hnot (hnu.2.2.2.2.2.2.2.2 c (List.contains_iff_mem.mp hc))

theorem setNatUncertBit_low (lr : BitVec 64) (bit i : Nat) (hi : i < 32) :
    (setNatUncertBit lr bit).getLsbD i = lr.getLsbD i := by
  unfold setNatUncertBit
  rw [BitVec.getLsbD_or, BitVec.getLsbD_shiftLeft]
  have hlt : ¬ (32 + bit ≤ i) := by lia
  simp [hlt]

theorem setNatUncertBit_toNat_mod (lr : BitVec 64) (bit : Nat) :
    (setNatUncertBit lr bit).toNat % 2 ^ 8 = lr.toNat % 2 ^ 8 := by
  have h1 : ∀ i < 8, ((setNatUncertBit lr bit).toNat % 2 ^ 8).testBit i = (lr.toNat % 2 ^ 8).testBit i := by
    intro i hi
    rw [Nat.testBit_mod_two_pow, Nat.testBit_mod_two_pow]
    simp only [hi, decide_true, Bool.true_and, BitVec.testBit_toNat]
    exact setNatUncertBit_low lr bit i (by lia)
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < 8
  · exact h1 i hi
  · rw [Nat.testBit_mod_two_pow, Nat.testBit_mod_two_pow]
    simp [hi]

theorem NatUncertOK.markNatUncert_bit {E : EnvT} {lr : BitVec 64} (hnu : NatUncertOK E lr)
    {bit : Nat} {N : ConLeche.Name}
    (hmap : (bit = 0 ∧ N = ConLeche.natPredName) ∨ (bit = 1 ∧ N = ConLeche.natAddName) ∨
      (bit = 2 ∧ N = ConLeche.natSubName) ∨ (bit = 3 ∧ N = ConLeche.natMulName) ∨
      (bit = 4 ∧ N = ConLeche.natPowName) ∨ (bit = 5 ∧ N = ConLeche.natBeqName) ∨
      (bit = 6 ∧ N = ConLeche.natBleName)) :
    NatUncertOK (E.markNatUncert N) (setNatUncertBit lr bit) := by
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, hhi, hsub⟩ := hnu
  rcases hmap with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    all_goals first
    | (intro c hc
       rcases List.mem_cons.mp hc with rfl | hc'
       · decide
       · exact hsub c hc')
    | (intro i hi1 hi2
       simp only [setNatUncertBit, BitVec.getLsbD_or, BitVec.getLsbD_shiftLeft, hhi i hi1 hi2]
       have hgt : i - (32 + 0) ≠ 0 ∧ i - (32 + 1) ≠ 0 ∧ i - (32 + 2) ≠ 0 ∧ i - (32 + 3) ≠ 0 ∧
         i - (32 + 4) ≠ 0 ∧ i - (32 + 5) ≠ 0 ∧ i - (32 + 6) ≠ 0 := by lia
       simp [BitVec.getLsbD_one, hgt])
    | (simp only [setNatUncertBit, EnvT.markNatUncert, List.contains_cons, BitVec.getLsbD_or,
        BitVec.getLsbD_shiftLeft, h0, h1, h2, h3, h4, h5, h6]
       first
       | (simp [ConLeche.natPredName, ConLeche.natAddName, ConLeche.natSubName, ConLeche.natMulName,
           ConLeche.natPowName, ConLeche.natBeqName, ConLeche.natBleName])
       | decide)

def LitBasisWk (st : Store) (fe : EnvV) (lr : BitVec 64) : Prop :=
  lr.getLsbD 0 = foundBaseWk st fe natWk ∧
    (lr.getLsbD 1, lr.getLsbD 2) =
      (foundBaseWk st fe (natWk ++ byteWk ++ strWk), foundBaseWk st fe (natWk ++ byteWk)) ∧
    NatUncertOK fe.base lr

theorem LitBasisWk.natUncert {st : Store} {fe : EnvV} {lr : BitVec 64} (h : LitBasisWk st fe lr) :
    NatUncertOK fe.base lr := h.2.2

end ConLecheX86.Prove.View
