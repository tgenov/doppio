-- Holds text of con-leche (https://github.com/leanprover/con-leche; Apache License 2.0: LICENSES/con-leche-LICENSE), changed.
module

public import ConLecheX86.M2.ExtKeep
public import ConLeche.Verify.Cached.PureRun
public import ConLeche.Semantics.DeclWF
import ConLeche.Verify.CheckDeclInv

public section

namespace ConLecheX86.Link.Kept

open ConLeche ConLeche.Verify ConLecheX86.Model

variable {pins : List NatOpPinSet}

/-! ## Lookups and tables across an accepted step -/

theorem find?_pushDelta (E : Env) (L : List ConstantInfo) (Q : List ProjTable) (n : Name) :
    (E.pushDelta L Q).find? n = (L.reverse.find? (·.name == n)).or (E.find? n) := by
  simp only [Env.pushDelta, Env.find?, List.find?_append]

/-- A name the step's constants do not carry is looked up as before. -/
theorem find?_pushDelta_of_not {E : Env} {L : List ConstantInfo} {Q : List ProjTable} {n : Name}
    (h : ∀ c ∈ L, c.name ≠ n) : (E.pushDelta L Q).find? n = E.find? n := by
  rw [find?_pushDelta, List.find?_eq_none.mpr (fun c hc he => h c (List.mem_reverse.mp hc)
    (by simpa using he))]
  rfl

/-- **An accepted step keeps every lookup.** -/
theorem checkDecl_find {E E' : Env} {d : Declaration}
    (h : checkDecl .verified (pureOps .verified) pins E d = .ok E') :
    ∀ n ci, E.find? n = some ci → E'.find? n = some ci := by
  intro n ci hf
  obtain ⟨-, hfr⟩ := Cached.checkDecl_fresh h
  have h1 := find?_pushDelta_of_not (E := E) (Q := declTables d) (fun c hc he => by
    have := hfr c hc; rw [he, hf] at this; exact nomatch this)
  unfold Env.find? at h1 ⊢
  rw [(Cached.checkDecl_pushes h).1]
  exact h1.trans hf

/-- **An accepted step keeps the table of every name already stored.** -/
theorem checkDecl_table {E E' : Env} {d : Declaration}
    (h : checkDecl .verified (pureOps .verified) pins E d = .ok E') :
    ∀ T, (E.find? T).isSome = true → E'.findTable? T = E.findTable? T := by
  intro T hT
  obtain ⟨-, hfr⟩ := Cached.checkDecl_fresh h
  have hfT : E'.find? T = E.find? T := by
    obtain ⟨ci, hci⟩ := Option.isSome_iff_exists.mp hT
    rw [hci]; exact checkDecl_find h T ci hci
  have hQ : ∀ t ∈ declTables d, t.structName ≠ T := by
    intro t ht he
    obtain ⟨cv, caps, hmem, hn⟩ := Cached.declTables_former ht
    have := hfr _ hmem
    simp only [ConstantInfo.name, ConstantInfo.toConstantVal] at this
    rw [hn, he] at this
    rw [this] at hT; exact nomatch hT
  unfold Env.findTable?
  rw [hfT]
  split
  · rw [(Cached.checkDecl_pushes h).2]
    simp only [Env.pushDelta, List.find?_append]
    rw [List.find?_eq_none.mpr (fun t ht he => hQ t (List.mem_reverse.mp ht) (by simpa using he))]
    rfl
  · next hn => exact absurd hT hn

/-! ## The chain of a fold segment -/

theorem pureRun_find {ds : List Declaration} {E E' : Env} (h : PureRun pins ds E E') :
    ∀ n ci, E.find? n = some ci → E'.find? n = some ci := by
  induction h with
  | nil => exact fun _ _ h => h
  | cons hd _ ih => exact fun n ci hf => ih n ci (checkDecl_find hd n ci hf)

theorem pureRun_table {ds : List Declaration} {E E' : Env} (h : PureRun pins ds E E') :
    ∀ T, (E.find? T).isSome = true → E'.findTable? T = E.findTable? T := by
  induction h with
  | nil => exact fun _ _ => rfl
  | @cons d ds E E₁ E' hd _ ih =>
    intro T hT
    have hT₁ : (E₁.find? T).isSome = true := by
      obtain ⟨ci, hci⟩ := Option.isSome_iff_exists.mp hT
      rw [checkDecl_find hd T ci hci]; rfl
    rw [ih T hT₁, checkDecl_table hd T hT]

theorem pureRun_envWF {ds : List Declaration} {E E' : Env} (h : PureRun pins ds E E')
    (hwf : EnvWF E) : EnvWF E' := by
  induction h with
  | nil => exact hwf
  | cons hd _ ih => exact ih (Semantics.checkDecl_envWF hwf hd)

theorem checkDecl_natUncert {E E' : Env} {d : Declaration}
    (h : checkDecl .verified (pureOps .verified) pins E d = .ok E') :
    ∀ c, (E.find? c).isSome = true → E'.isNatUncert c = E.isNatUncert c := by
  intro c hc
  obtain ⟨-, hrun, -⟩ := Semantics.checkDeclRun_ofEnvFactsK h
  cases d with
  | defnDecl cv value hint =>
    obtain ⟨type', value', hcv, -, hnatB, -, -⟩ := hrun
    rcases hnatB with ⟨rfl, -⟩ | ⟨-, rfl⟩
    · rfl
    · have hne : c ≠ cv.name := fun he => by
        have hnone := Option.isNone_iff_eq_none.mp hcv.1
        rw [← he] at hnone; rw [hnone] at hc; exact nomatch hc
      simp [Env.isNatUncert, Env.markNatUncert, hne]
  | thmDecl _ _ => obtain ⟨-, _, _, _, -, -, rfl⟩ := hrun; rfl
  | opaqueDecl _ _ => obtain ⟨-, _, _, _, -, rfl, -⟩ := hrun; rfl
  | axiomDecl _ =>
    rcases hrun with ⟨-, -, -, -, -, rfl⟩ | ⟨-, _, -, -, hdisj⟩
    · rfl
    · rcases hdisj with ⟨-, rfl⟩ | ⟨-, -, rfl⟩ | ⟨-, -, rfl⟩ | ⟨-, -, -, -, -, -, -, rfl⟩ <;> rfl
  | quotDecl _ _ => obtain ⟨-, -, -, -, rfl⟩ := hrun; rfl
  | indDecl block nP =>
    obtain ⟨hK, -⟩ := ConLeche.checkDecl_inv h
    simp only [ConLeche.checkDeclKind] at hK
    by_cases hok : indParamsOk nP block = true
    · rw [ite_eq_left hok] at hK
      cases hr : readBlock nP block with
      | error _ => rw [hr] at hK; exact nomatch hK
      | ok p =>
        rw [hr] at hK
        obtain ⟨env₁, hblk, hK2⟩ := exceptBind_ok hK
        have he : env₁ = E' := by
          cases hro : blockReadsOk env₁.find? p with
          | error _ => rw [hro] at hK2; exact nomatch hK2
          | ok _ => rw [hro] at hK2; exact Except.ok.inj hK2
        subst he
        have hp := Cached.checkBlock_pushes hblk
        simp [Env.isNatUncert, hp, Env.pushDelta]
    · rw [ite_eq_right hok] at hK; exact nomatch hK

theorem pureRun_natUncert {ds : List Declaration} {E E' : Env} (h : PureRun pins ds E E') :
    ∀ c, (E.find? c).isSome = true → E'.isNatUncert c = E.isNatUncert c := by
  induction h with
  | nil => exact fun _ _ => rfl
  | @cons d ds E E₁ E' hd _ ih =>
    intro c hc
    have hc₁ : (E₁.find? c).isSome = true := by
      obtain ⟨ci, hci⟩ := Option.isSome_iff_exists.mp hc
      rw [checkDecl_find hd c ci hci]; rfl
    rw [ih c hc₁, checkDecl_natUncert hd c hc]

/-- **A boundary environment is extended by every later one** (as `EnvExtT` says), given the
stored facts at the earlier one. -/
theorem envExt_of_run {ds : List Declaration} {E E' : Env} (hS : StoredFactsT E)
    (h : PureRun pins ds E E') : EnvExtT E E' :=
  ⟨pureRun_find h, pureRun_table h, hS, pureRun_natUncert h⟩

/-! ## Resolution grows with the environment -/

theorem res_pushDelta {E : Env} {L : List ConstantInfo} {Q : List ProjTable}
    (hfr : ∀ c ∈ L, E.find? c.name = none) {e : Expr} (he : ResT E e) :
    ResT (E.pushDelta L Q) e :=
  resolves_mono (fun n hn => by
    obtain ⟨ci, hci⟩ := Option.isSome_iff_exists.mp hn
    rw [find?_pushDelta_of_not (fun c hc he => by
      have := hfr c hc; rw [he, hci] at this; exact nomatch this), hci]; rfl) he

theorem pureRun_res {ds : List Declaration} {E E' : Env} (h : PureRun pins ds E E') {e : Expr}
    (he : ResT E e) : ResT E' e :=
  resolves_mono (fun n hn => by
    obtain ⟨ci, hci⟩ := Option.isSome_iff_exists.mp hn
    rw [pureRun_find h n ci hci]; rfl) he

end ConLecheX86.Link.Kept
