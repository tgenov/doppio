import ConLecheX86.Prove.View.LitBasisDef
import X86WP.Heap.Window
import X86WP.Heap.Narrow
import X86WP.Heap.Field

open Kraken.X64
open X86WP X86WP.Heap SepProp
open ConLeche ConLecheX86.Model ConLecheX86.Prove.View

namespace ConLecheX86.F2.Prove.View.NatUncert

/-- The upper 32-bit word of `S_LIT_RES` (`708(%r14)`), as `BitVec.setWidth 32 (lr >>> 32)`. -/
abbrev lrHi32 (lr : BitVec 64) : BitVec 32 :=
  BitVec.setWidth 32 (lr >>> 32)

theorem lrHi32_getLsbD (lr : BitVec 64) {i : Nat} (hi : i < 32) :
    (lrHi32 lr).getLsbD i = lr.getLsbD (32 + i) := by
  simp [lrHi32, BitVec.getLsbD_ushiftRight, hi, Nat.add_comm]

/-- Read `708(%r14)` (32-bit) from `((S + 704#64) ↦₆₄ lr)`. -/
theorem lit_rd708 {P F : SepProp} {S lr : BitVec 64} (h : P ⊢ ((S + 704#64) ↦₆₄ lr) ∗ F) :
    MemRd (Satisfies P) (S + 708#64) .W32 (lrHi32 lr) := by
  have hr := MemRd.of_pts64_at (off := 4) (w := .W32) h (by decide)
  rw [show S + 704#64 + BitVec.ofNat 64 4 = S + 708#64 by rw [BitVec.add_assoc]; rfl] at hr
  have heq : wordOfBytes .W32 (((bytesW .W64 lr).drop 4).take Width.W32.bytes) = lrHi32 lr := by
    have h1 := wordOfBytes_bytesW64 lr 4 .W32 (by decide)
    exact h1
  rwa [heq] at hr

/-- Write `708(%r14)` (32-bit) into `((S + 704#64) ↦₆₄ lr)`, yielding `putW lr 4 .W32 v`. -/
theorem lit_wr708 {P F : SepProp} {S lr : BitVec 64} {v : BitVec 32}
    (h : P ⊢ ((S + 704#64) ↦₆₄ lr) ∗ F) :
    MemWr (Satisfies P) (S + 708#64) .W32 v
      (Satisfies (((S + 704#64) ↦₆₄ putW lr 4 .W32 v) ∗ F)) := by
  have h' : P ⊢ ((S + 704#64) ↦ₛ bytesW .W64 lr) ∗ F := by rw [← ptsW_eq]; exact h
  have hw := MemWr.of_bytes_at (off := 4) (w := .W32) (v := v) h' (by simp)
  rw [show S + 704#64 + BitVec.ofNat 64 4 = S + 708#64 by rw [BitVec.add_assoc]; rfl] at hw
  have hrep : replaceWindow (bytesW .W64 lr) 4 Width.W32.bytes (bytesW .W32 v) =
      bytesW .W64 (putW lr 4 .W32 v) :=
    (bytesW_putW lr 4 .W32 v (by decide)).symm
  rw [hrep, ← ptsW_eq] at hw
  exact hw

private theorem mask32_ne : ∀ j < 32, j ≠ 5 → (32#32).getLsbD j = false := by decide
private theorem mask64_ne : ∀ j < 32, j ≠ 6 → (64#32).getLsbD j = false := by decide
private theorem mask66_ne : ∀ j < 32, j ≠ 1 → j ≠ 6 → (66#32).getLsbD j = false := by decide

theorem putW_hi32_or (lr : BitVec 64) {bit : Nat} (hb : bit < 7) :
    putW lr 4 .W32 (lrHi32 lr ||| (1#32 <<< bit)) = setNatUncertBit lr bit := by
  rw [putW_hi32]
  unfold lrHi32 setNatUncertBit
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  simp only [BitVec.getLsbD_append, BitVec.getLsbD_extractLsb', BitVec.getLsbD_or,
    BitVec.getLsbD_shiftLeft, BitVec.getLsbD_setWidth, BitVec.getLsbD_ushiftRight,
    BitVec.getLsbD_one]
  by_cases h32 : i < 32
  · have hlt2 : i < 32 + bit := by lia
    simp [h32, hlt2]
  · have hlt32 : i - 32 < 32 := by lia
    have hi64 : i < 64 := hi
    have hadd : 32 + (i - 32) = i := by lia
    have hsub : i - (32 + bit) = i - 32 - bit := by lia
    have hle : (i < 32 + bit) ↔ (i - 32 < bit) := by lia
    simp only [h32, ↓reduceIte, hlt32, hi64, decide_true, Bool.true_and, hadd, hsub, hle]
    by_cases hbi : i - 32 < bit <;> simp [hbi]

theorem test32_iff {E : EnvT} {lr : BitVec 64} (h : NatUncertOK E lr) :
    ((lrHi32 lr &&& 32#32) == 0#32) = !E.natUncert.contains natBeqName := by
  have h5 : (lrHi32 lr).getLsbD 5 = E.natUncert.contains natBeqName := by
    rw [lrHi32_getLsbD lr (by decide)]; exact h.2.2.2.2.2.1
  rw [← h5]
  generalize lrHi32 lr = w
  cases hw5 : w.getLsbD 5 with
  | false =>
    simp only [Bool.not_false, beq_iff_eq]
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    simp only [BitVec.getLsbD_and, BitVec.getLsbD_zero]
    by_cases h5i : i = 5
    · subst h5i; rw [hw5]; rfl
    · rw [mask32_ne i hi h5i]; exact Bool.and_false _
  | true =>
    simp only [Bool.not_true, beq_eq_false_iff_ne]
    intro heq
    have h0 := congrArg (fun v => v.getLsbD 5) heq
    rw [BitVec.getLsbD_and, hw5, BitVec.getLsbD_zero] at h0
    exact Bool.false_ne_true h0.symm

theorem test64_iff {E : EnvT} {lr : BitVec 64} (h : NatUncertOK E lr) :
    ((lrHi32 lr &&& 64#32) == 0#32) = !E.natUncert.contains natBleName := by
  have h6 : (lrHi32 lr).getLsbD 6 = E.natUncert.contains natBleName := by
    rw [lrHi32_getLsbD lr (by decide)]; exact h.2.2.2.2.2.2.1
  rw [← h6]
  generalize lrHi32 lr = w
  cases hw6 : w.getLsbD 6 with
  | false =>
    simp only [Bool.not_false, beq_iff_eq]
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    simp only [BitVec.getLsbD_and, BitVec.getLsbD_zero]
    by_cases h6i : i = 6
    · subst h6i; rw [hw6]; rfl
    · rw [mask64_ne i hi h6i]; exact Bool.and_false _
  | true =>
    simp only [Bool.not_true, beq_eq_false_iff_ne]
    intro heq
    have h0 := congrArg (fun v => v.getLsbD 6) heq
    rw [BitVec.getLsbD_and, hw6, BitVec.getLsbD_zero] at h0
    exact Bool.false_ne_true h0.symm

theorem test66_iff {E : EnvT} {lr : BitVec 64} (h : NatUncertOK E lr) :
    ((lrHi32 lr &&& 66#32) == 0#32) =
      !(E.natUncert.contains natAddName || E.natUncert.contains natBleName) := by
  have h1 : (lrHi32 lr).getLsbD 1 = E.natUncert.contains natAddName := by
    rw [lrHi32_getLsbD lr (by decide)]; exact h.2.1
  have h6 : (lrHi32 lr).getLsbD 6 = E.natUncert.contains natBleName := by
    rw [lrHi32_getLsbD lr (by decide)]; exact h.2.2.2.2.2.2.1
  rw [← h1, ← h6]
  generalize lrHi32 lr = w
  cases hw1 : w.getLsbD 1 <;> cases hw6 : w.getLsbD 6
  · simp only [Bool.or_false, Bool.not_false, beq_iff_eq]
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    simp only [BitVec.getLsbD_and, BitVec.getLsbD_zero]
    by_cases h1i : i = 1
    · subst h1i; rw [hw1]; rfl
    · by_cases h6i : i = 6
      · subst h6i; rw [hw6]; rfl
      · rw [mask66_ne i hi h1i h6i]; exact Bool.and_false _
  · simp only [Bool.or_true, Bool.not_true, beq_eq_false_iff_ne]
    intro heq
    have h0 := congrArg (fun v => v.getLsbD 6) heq
    rw [BitVec.getLsbD_and, hw6, BitVec.getLsbD_zero] at h0
    exact Bool.false_ne_true h0.symm
  · simp only [Bool.true_or, Bool.not_true, beq_eq_false_iff_ne]
    intro heq
    have h0 := congrArg (fun v => v.getLsbD 1) heq
    rw [BitVec.getLsbD_and, hw1, BitVec.getLsbD_zero] at h0
    exact Bool.false_ne_true h0.symm
  · simp only [Bool.true_or, Bool.not_true, beq_eq_false_iff_ne]
    intro heq
    have h0 := congrArg (fun v => v.getLsbD 1) heq
    rw [BitVec.getLsbD_and, hw1, BitVec.getLsbD_zero] at h0
    exact Bool.false_ne_true h0.symm

theorem test_bit_hi {E : EnvT} {lr : BitVec 64} (h : NatUncertOK E lr) {bit : Nat}
    (h1 : 7 ≤ bit) (h2 : bit < 32) :
    ((lrHi32 lr &&& (1#32 <<< bit)) == 0#32) = true := by
  have hb : (lrHi32 lr).getLsbD bit = false := by
    rw [lrHi32_getLsbD lr h2]
    exact h.2.2.2.2.2.2.2.1 (32 + bit) (by lia) (by lia)
  rw [beq_iff_eq]
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  simp only [BitVec.getLsbD_and, BitVec.getLsbD_shiftLeft, BitVec.getLsbD_zero]
  by_cases he : i = bit
  · subst he; simp [hb]
  · by_cases hle : bit ≤ i
    · have hne : i - bit ≠ 0 := by lia
      simp [BitVec.getLsbD_one, hne]
    · simp [hle]

theorem test_bit_lo {E : EnvT} {lr : BitVec 64} (h : NatUncertOK E lr) {bit : Nat} (hb : bit < 7) :
    ((lrHi32 lr &&& (1#32 <<< bit)) == 0#32) = !E.natUncert.contains (natOpNames.getD bit .anonymous) := by
  have hbit : (lrHi32 lr).getLsbD bit = E.natUncert.contains (natOpNames.getD bit .anonymous) := by
    rw [lrHi32_getLsbD lr (by lia)]
    rcases h with ⟨h0, h1, h2, h3, h4, h5, h6, -⟩
    match bit, hb with
    | 0, _ => exact h0
    | 1, _ => exact h1
    | 2, _ => exact h2
    | 3, _ => exact h3
    | 4, _ => exact h4
    | 5, _ => exact h5
    | 6, _ => exact h6
  cases hval : E.natUncert.contains (natOpNames.getD bit .anonymous) with
  | false =>
    rw [hval] at hbit
    simp only [Bool.not_false, beq_iff_eq]
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    simp only [BitVec.getLsbD_and, BitVec.getLsbD_shiftLeft, BitVec.getLsbD_zero]
    by_cases he : i = bit
    · subst he; simp [hbit]
    · by_cases hle : bit ≤ i
      · have hne : i - bit ≠ 0 := by lia
        simp [BitVec.getLsbD_one, hne]
      · simp [hle]
  | true =>
    rw [hval] at hbit
    simp only [Bool.not_true, beq_eq_false_iff_ne]
    intro heq
    have := congrArg (fun v => v.getLsbD bit) heq
    simp [BitVec.getLsbD_and, BitVec.getLsbD_shiftLeft, hbit] at this
    lia

end ConLecheX86.F2.Prove.View.NatUncert
