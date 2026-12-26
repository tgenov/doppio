import ConLecheX86.Prove.View.RBaseHere
import ConLecheX86.F2.Compose.Values.PinsCIGeo
import ConLecheX86.F2.Prove.F9.IfaceWholeM
import ConLecheX86.F2.Prove.View.WholeM
import ConLecheX86.F2.Prove.View.WholeLaws
import ConLecheX86.F2.Prove.View.Laws.Basic
import ConLecheX86.F2.Compose.Bridge.PinViewWhole
import ConLecheX86.F2.Compose.Values.ArmsGeoM
import ConLecheX86.F2.Compose.Values.PinsCIWhole
import ConLecheX86.F2.Compose.Bridge.KeptLit
import ConLecheX86.Prove.View.LitView
import ConLecheX86.F2.Compose.OuterKeep
import ConLecheX86.F2.Prove.F9.ArmsWholeFacts
import ConLecheX86.Hand.F2.Prove.F9.ArmsIface2R
import ConLecheX86.Hand.F2.Prove.F9.IfaceWholeR
import ConLecheX86.Hand.F2.Prove.F9.PinsC.BridgeR
import ConLecheX86.Prove.F9.PinsC.BiSlots

open Kraken.X64

open X86WP X86WP.Heap X86WP.Mech SepProp
open X86WP (XHost)
open ConLeche ConLecheX86.Model ConLecheX86.Model.Arms ConLecheX86.Prove.Store
open ConLecheX86.F2.Prove.F9.PinsC (QX QCells QRep QAcc CheckStep MakeStep)
open ConLecheX86.F2.Prove.F9.IfaceWhole (Outer DG St St.rs fvW GrowsW LoOKW newAtW_refl)
open ConLecheX86.F2.Prove.View (KeptW wTGeom wT)
open ConLecheX86.F2.Prove.F0.LayoutMap (LMap)
open ConLecheX86.F2.Compose.Values.PinsCIGeo (qcells_congr cacheWordsQ_eq wTGeom_two keptW' keptGeom_walk
  withStW qxOf gNext TG)
open ConLecheX86.Compose.Values.PinsCIGeo (ac_pure)
open ConLecheX86.F2.Compose.Bridge.KeptLit (keptRestLM keptRestW_lit)

namespace ConLecheX86.F2.Compose.Values.PinsCIGeoM

variable [XHost]

theorem keptAccW_walkM {M : LMap} {S B : BitVec 64} {k : KeptW} {gen : BitVec 32} {ws : List (BitVec 64)} {num : ConLecheX86.F2.Prove.Walk.Wn.NumK}
    (h : ConLecheX86.F2.Prove.View.WholeM.keptAccW M S B k) (hl : ws.length = k.walk.length) :
    ConLecheX86.F2.Prove.View.WholeM.keptAccW M S B (keptW' k gen ws num) := by
  obtain ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13⟩ := h
  refine ⟨a1, a2, a3, a4, a5, ?_, ?_, a8, a9, a10, a11, a12, a13⟩
  · show WrOK k.wb (8 * ws.length)
    rw [hl]; exact a6
  · show k.wb.toNat + 8 * ws.length ≤ 2 ^ 64
    rw [hl]; exact a7

section View

variable {L2 : Lim2} (O : Outer L2) (M : LMap)

omit [XHost] in
def keptFr (M : LMap) (S : BitVec 64) (k : KeptW) : SepProp :=
  ConLecheX86.Prove.Kept.XCells S k.x ∗ ConLecheX86.Prove.Kept.PairCells S k.p ∗ ConLecheX86.Prove.Kept.LGCells S k.l ∗
    ConLecheX86.Prove.Kept.DCells S ConLecheX86.Prove.View.oRuleB ConLecheX86.Prove.View.oRuleM ConLecheX86.Prove.View.oRuleS k.rule ∗
    ConLecheX86.Prove.Kept.DCells S ConLecheX86.Prove.View.oLeqvB ConLecheX86.Prove.View.oLeqvM ConLecheX86.Prove.View.oLeqvS k.leqv ∗ ((S + 464#64) ↦₃₂ k.irOne) ∗
    ((S + 472#64) ↦₆₄ k.ilTop) ∗ ((S + 480#64) ↦₆₄ k.ilK) ∗
    ConLecheX86.Prove.Nat.Node.LimbCells S (ConLecheX86.Prove.View.WholeM.limbW M.toLMap S) k.lsp ∗ ConLecheX86.Prove.Nat.Node.BoolCells S k.bt k.bf ∗
    k.lbvI.cells S ∗ T1MCells S k.t1m ∗ T2MCells S k.t2m ∗ ConLecheX86.F2.Compose.Bridge.KeptTblB.memRest S k.mem ∗
    (ConLecheX86.Hand.Kept.WkTab.doorLeft S ∗ ConLecheX86.F2.Prove.Kept.MemoTable.tblCellsD S k.mem) ∗ ((S + 448#64) ↦₆₄ k.irTop) ∗ ((S + 456#64) ↦₆₄ k.irK) ∗ ((S + 3840#64) ↦₆₄ k.irK48)

omit [XHost] in
theorem keptCells_split (M : LMap) (S B : BitVec 64) (k : KeptW) : ConLecheX86.F2.Prove.View.WholeM.keptCellsW M S B k =
    ((ConLecheX86.Prove.Store.LitCell S k.lr ∗ keptFr M S k) ∗ (((S + 928#64) ↦₆₄ k.wb) ∗ ((S + 532#64) ↦₃₂ k.gen) ∗ (k.wb ↦₆₄* k.walk)) ∗
      ConLecheX86.F2.Prove.F9.PinsC.MemoCells S k.mem.num) := by
  rw [ConLecheX86.F2.Compose.Bridge.KeptNum.cells_numOf, ConLecheX86.F2.Prove.F9.PinsC.memoCells_eq]
  unfold ConLecheX86.F2.Compose.Bridge.KeptNum.others ConLecheX86.F2.Compose.Bridge.RangeTabK.keptOthersW ConLecheX86.F2.Compose.Bridge.RangeTabK.walkW ConLecheX86.F2.Prove.View.walkCellsW keptFr ConLecheX86.F2.Prove.Kept.MemoTable.tblCells0
  rw [ConLecheX86.Hand.Kept.WkTab.doorCells_slot]
  generalize ConLecheX86.F2.Prove.Walk.Wn.NumCells S _ = N
  generalize ConLecheX86.F2.Prove.Kept.MemoTable.tblCellsD S k.mem = T0
  generalize ConLecheX86.F2.Compose.Bridge.KeptTblB.memRest S k.mem = M0
  ac_rfl

def frW (S B : BitVec 64) (σ : St L2) (g : DG O) : SepProp :=
  keptFr M S g.w.kept ∗ ConLecheX86.Prove.F7.TowerCell S false ∗ O.cells S B σ g.o

omit [XHost] in
/-- The reordering of `vw_split`, on any cells. -/
theorem ac14 (SC TC EC HC LR KR Part928 Part532 Wws N LC FC TW OC P : SepProp) :
    ((SC ∗ TC ∗ EC ∗ HC ∗ ((LR ∗ KR) ∗ (Part928 ∗ Part532 ∗ Wws) ∗ N)) ∗ ((LC ∗ FC ∗ TW) ∗ OC ∗ P)) =
      (P ∗ ((SC ∗ TC ∗ EC ∗ FC ∗ LC ∗ HC ∗ (Part532 ∗ Part928 ∗ Wws) ∗ LR ∗ N) ∗ (KR ∗ TW ∗ OC))) := by
  ac_rfl

/-- **The view over the map IS the pure part, the helpers' cells and the frame.** -/
theorem vw_split (i0 : StoreTImg) (S B : BitVec 64) (σ : St L2) (g : DG O) (env : Env) (lo : BitVec 64) :
    ConLecheX86.F2.Prove.F9.IfaceWholeM.VW O M S B σ g =
      (⌜ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g⌝ ∗ (QCells (qxOf O i0 S B σ g env lo) ∗
        frW O M S B σ g)) := by
  rw [ConLecheX86.F2.Prove.F9.IfaceWholeM.v_whole]
  show (StoreCells2 B S g.w.img ∗ wT.cells S g.w.tv ∗ ConLecheX86.Prove.Env.EnvCells S g.w.env ∗
      ConLecheX86.Prove.Store.pointsToWords32 (S + 8192#64) g.w.hs ∗
      ConLecheX86.F2.Prove.View.WholeM.keptCellsW M S B g.w.kept) ∗
      ((ConLecheX86.Prove.F7.LimitCell S g.lim ∗ ConLecheX86.Prove.F7.FuelCell S g.phi ∗
        ConLecheX86.Prove.F7.TowerCell S false) ∗ O.cells S B σ g.o ∗
        ⌜ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g⌝) = _
  rw [keptCells_split, ConLecheX86.Prove.F9.Pin.words32_eq]
  exact ac14 (StoreCells2 B S g.w.img) (wT.cells S g.w.tv) (ConLecheX86.Prove.Env.EnvCells S g.w.env)
    (X86WP.Heap.pointsToWords32 (S + 8192#64) g.w.hs) (ConLecheX86.Prove.Store.LitCell S g.w.kept.lr)
    (keptFr M S g.w.kept)
    ((S + 928#64) ↦₆₄ g.w.kept.wb) ((S + 532#64) ↦₃₂ g.w.kept.gen) (g.w.kept.wb ↦₆₄* g.w.kept.walk)
    (ConLecheX86.F2.Prove.F9.PinsC.MemoCells S g.w.kept.mem.num) (ConLecheX86.Prove.F7.LimitCell S g.lim) (ConLecheX86.Prove.F7.FuelCell S g.phi)
    (ConLecheX86.Prove.F7.TowerCell S false) (O.cells S B σ g.o)
    ⌜ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g⌝

/-- The view over the map held: its pure part holds. -/
theorem pureW_of_held {S B : BitVec 64} {σ : St L2} {g : DG O}
    (hv : ∃ h, (ConLecheX86.F2.Prove.F9.IfaceWholeM.VW O M S B σ g).holds h) :
    ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g := by
  obtain ⟨h, hh⟩ := hv
  have he : ConLecheX86.F2.Prove.F9.IfaceWholeM.VW O M S B σ g =
      (⌜ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g⌝ ∗
        (ConLecheX86.F2.Prove.View.WholeM.WholeCells M S B g.w ∗
          ConLecheX86.Prove.F7.KnotWords S g.lim g.phi false ∗ O.cells S B σ g.o)) := by
    rw [ConLecheX86.F2.Prove.F9.IfaceWholeM.v_whole]
    exact ac_pure _ _ _ _
  rw [he, pure_sepConj] at hh
  exact hh.1

theorem okv_of_pureW
    {S B : BitVec 64} {σ : St L2} {g : DG O}
    (hP : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g) : ∃ env, EnvOKV σ.rs.store (fvW σ) env := by
  have hwf : σ.rs.store.WF := hP.1.1.wf
  have hE : ConLecheX86.F2.Prove.F7.EnvOKW (fvW σ) σ.rs.store g.w.img g.w.env := hP.1.2.2.1
  have hH : ConLecheX86.Prove.View.HOKW (fvW σ) σ.rs.store g.w.hs := hP.1.2.2.2.1
  obtain ⟨env, hd⟩ := Option.isSome_iff_exists.mp hE.envDec
  obtain ⟨os, hos⟩ := ConLecheX86.F2.Compose.Bridge.PinViewWhole.pv_mapM_some
    (f := σ.rs.store.decCI) (l := (fvW σ).ovl) (fun c hc => by cases hc)
  exact ⟨_, ConLecheX86.F2.Compose.Bridge.PinViewWhole.envOKV_ovl hwf hE.rep hd hos hH.wkOK⟩

/-- **The helpers' representation from the view's pure part over the map.** -/
theorem qrep_of {i0 : StoreTImg} {S B : BitVec 64} {σ : St L2} {g : DG O} {env : Env} {lo : BitVec 64}
    (hP : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g) (hlo : LoOKW O g lo) (hgeo : wTGeom i0 g.w.tv)
    (hokv : EnvOKV σ.rs.store (fvW σ) env) : QRep (qxOf O i0 S B σ g env lo) := by
  have hE : ConLecheX86.F2.Prove.F7.EnvOKW (fvW σ) σ.rs.store g.w.img g.w.env := hP.1.2.2.1
  have hH : ConLecheX86.Prove.View.HOKW (fvW σ) σ.rs.store g.w.hs := hP.1.2.2.2.1
  have hK : ConLecheX86.F2.Prove.View.WholeM.keptOKW M L2 (fvW σ) g.w.img g.w.kept σ.rs := hP.1.2.2.2.2
  exact
    { img := hP.1.1
      tab := ⟨⟨hP.1.2.1, hgeo⟩, hE.decls⟩
      env := hE.rep
      okv := hokv
      pins := hH.bi
      fuel := ConLecheX86.F2.Prove.F9.IfaceWholeM.phi_lt_of_pureW O hP
      slack := hlo
      wlen := hK.1.walkLen
      wfit := hK.2.wfit
      stamps := hK.1.stamps
      lit := ConLecheX86.Prove.View.litBasis_of_wk hH hK.2.lit.1
      closed := hP.closed
      res := hK.2.res }

/-- **The R bits are sound at a state whose view over the map holds** (`KeptMore M`'s `res`). -/
theorem res_of_pureW {S B : BitVec 64} {σ : St L2} {g : DG O}
    (hP : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g) (env : Env)
    (hokv : EnvOKV σ.rs.store (fvW σ) env) : ConLecheX86.Link.ResOK env σ.rs.store := by
  have hK : ConLecheX86.F2.Prove.View.WholeM.keptOKW M L2 (fvW σ) g.w.img g.w.kept σ.rs := hP.1.2.2.2.2
  exact ConLecheX86.Prove.View.RBase.here hP.1.1.wf hK.2.res hokv.decode

/-- **The helpers' access facts from the view's over the map** (`WrOK S M.endB` and the H-area bound
`8192 + 4 * |hs| ≤ M.endB`). -/
theorem qacc_of {i0 : StoreTImg} {S B : BitVec 64} {σ : St L2} {g : DG O} {env : Env} {lo : BitVec 64}
    (hP : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g)
    (hA : ConLecheX86.Prove.F9.IfaceWholeM.AccW M.toLMap S B) : QAcc (qxOf O i0 S B σ g env lo) := by
  have hW : ConLecheX86.F2.Prove.View.WholeM.WholeAcc M S B g.w := hP.2.1 hA
  have hK : ConLecheX86.F2.Prove.View.WholeM.keptOKW M L2 (fvW σ) g.w.img g.w.kept σ.rs := hP.1.2.2.2.2
  have hka : ConLecheX86.F2.Prove.View.WholeM.keptAccW M S B g.w.kept := hW.2.2.2
  refine ⟨hW.1, hW.2.1, hW.2.2.1, hA.1.1.sub 8192 _ hP.2.2.2.1, ?_, ConLecheX86.F2.Compose.Bridge.KeptNum.numAcc_of hka⟩
  have h6 : WrOK g.w.kept.wb (8 * g.w.kept.walk.length) := hka.2.2.2.2.2.1
  rw [hK.1.walkLen] at h6
  exact h6

/-- **A check's step closes the view over the map** at the layout with the check's fuel word and walk memo. -/
theorem close_check {i0 : StoreTImg} {S B : BitVec 64} {σ : St L2} {g : DG O} {env : Env} {lo : BitVec 64}
    (hP : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g) (hlo : LoOKW O g lo) (hgeo : wTGeom i0 g.w.tv)
    (x' : QX (TG i0)) (hc : CheckStep (qxOf O i0 S B σ g env lo) x') (hq : QRep x') :
    ∃ g' : DG O, (QCells x' ∗ frW O M S B σ g ⊢ ConLecheX86.F2.Prove.F9.IfaceWholeM.VW O M S B σ g') ∧
      GrowsW O σ g σ g' ∧ LoOKW O g' lo ∧ wTGeom i0 g'.w.tv := by
  obtain ⟨hS, hB, -, himg, htv, -, -, he, hhs, hf, hlim, hwb, -, hlr⟩ := hc
  have hK : ConLecheX86.F2.Prove.View.WholeM.keptOKW M L2 (fvW σ) g.w.img g.w.kept σ.rs := hP.1.2.2.2.2
  have hl : x'.ws.length = g.w.kept.walk.length := hq.wlen.trans hK.1.walkLen.symm
  have hP' : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ
      (gNext O g g.w.img g.w.tv x'.gen x'.ws x'.f g.o x'.num) := by
    refine ⟨⟨hP.1.1, hP.1.2.1, hP.1.2.2.1, hP.1.2.2.2.1,
      ConLecheX86.F2.Compose.Bridge.KeptNum.keptOK_setNum (k := { g.w.kept with gen := x'.gen, walk := x'.ws }) ⟨{ hK.1 with walkLen := hq.wlen, stamps := hq.stamps }, { hK.2 with }⟩ _ _⟩, fun hA => ?_,
      Nat.le_trans hf hP.2.2.1, hP.2.2.2⟩
    have hW : ConLecheX86.F2.Prove.View.WholeM.WholeAcc M S B g.w := hP.2.1 hA
    exact ⟨hW.1, hW.2.1, hW.2.2.1, keptAccW_walkM hW.2.2.2 hl⟩
  refine ⟨gNext O g g.w.img g.w.tv x'.gen x'.ws x'.f g.o x'.num, ?_, ?_, hlo, hgeo⟩
  · rw [vw_split O M i0 S B σ _ env lo,
      qcells_congr (y := qxOf O i0 S B σ (gNext O g g.w.img g.w.tv x'.gen x'.ws x'.f g.o x'.num) env lo)
        hS hB himg htv he rfl hlim hhs rfl hwb rfl hlr rfl]
    exact pure_intro hP'
  · exact ⟨ConLecheX86.Model.Store.Ext.refl _, List.prefix_refl _, rfl, rfl,
      ConLecheX86.F2.Prove.F9.Arms.Whole.envGeom_refl _, Nat.le_refl _,
      fun _ _ => rfl, List.prefix_refl _, ⟨rfl, rfl, rfl⟩, keptGeom_walk hl, rfl, rfl, rfl, newAtW_refl O g,
      O.grows_refl σ g.o, ConLecheX86.F2.Prove.F9.IfaceWhole.hotGeomW_refl _,
      ConLecheX86.F2.Prove.F9.IfaceWhole.fireNewW_of_off_eq O rfl,
      fun _ _ _ => rfl⟩

/-- **A maker's step closes the view over the map** at the layout with the maker's store image, tables image,
fuel word and walk memo, at the state with the maker's store. -/
theorem close_make
    (hO : ∀ (S B : BitVec 64) (σ σ' : St L2) (o : O.O),
      (Store.Ext σ.rs.store σ'.rs.store ∧ σ'.pst = σ.pst ∧ σ'.pins = σ.pins ∧ σ'.inl = σ.inl) →
        ∃ o' : O.O, O.grows σ o σ' o' ∧ (O.cells S B σ o ⊢ O.cells S B σ' o'))
    {i0 : StoreTImg} {S B : BitVec 64} {σ : St L2} {g : DG O}
    {env : Env} {lo : BitVec 64} (hP : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g) (hlo : LoOKW O g lo)
    (hgeo : wTGeom i0 g.w.tv) (x' : QX (TG i0)) (hm : MakeStep (qxOf O i0 S B σ g env lo) x') (hq : QRep x') :
    ∃ g' : DG O,
      (QCells x' ∗ frW O M S B σ g ⊢ ConLecheX86.F2.Prove.F9.IfaceWholeM.VW O M S B (withStW σ x'.st) g') ∧
      GrowsW O σ g (withStW σ x'.st) g' ∧ LoOKW O g' lo ∧ wTGeom i0 g'.w.tv := by
  obtain ⟨hS, hB, ⟨hx, hgr, hcw, hdecl, hnat, hstr, hR⟩, -, -, he, hhs, hf, hlim, hwb, -, hacc, hlr⟩ := hm
  have hE : ConLecheX86.F2.Prove.F7.EnvOKW (fvW σ) σ.rs.store g.w.img g.w.env := hP.1.2.2.1
  have hH : ConLecheX86.Prove.View.HOKW (fvW σ) σ.rs.store g.w.hs := hP.1.2.2.2.1
  have hK : ConLecheX86.F2.Prove.View.WholeM.keptOKW M L2 (fvW σ) g.w.img g.w.kept σ.rs := hP.1.2.2.2.2
  have hss : ConLecheX86.F2.Prove.F7.StoreStep2 σ.rs.store x'.st g.w.img x'.img :=
    ConLecheX86.F2.Prove.F7.StoreStep2.mk' hgr
      (fun h ent h1 h2 w hw => hcw h ent h1 h2 w (by rw [cacheWordsQ_eq]; exact hw)) hdecl hnat hstr hR.1
  have hl : x'.ws.length = g.w.kept.walk.length := hq.wlen.trans hK.1.walkLen.symm
  obtain ⟨o', hog, hoc⟩ := hO S B σ (withStW σ x'.st) g.o ⟨hx, rfl, rfl, rfl⟩
  have hK' := ConLecheX86.F2.Prove.View.WholeM.kept_stepM M (ConLecheX86.F2.Prove.View.wholeLaws L2) hK hP.1.1 hx hss
  have hP' : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B (withStW σ x'.st)
      (gNext O g x'.img x'.tv x'.gen x'.ws x'.f o' x'.num) := by
    refine ⟨⟨hq.img, hq.tab.1.1, ConLecheX86.F2.Prove.View.law_env_step hE hP.1.1 hx hss,
      ConLecheX86.F2.Prove.View.law_h_step hH hx,
      ConLecheX86.F2.Compose.Bridge.KeptNum.keptOK_setNum (k := { g.w.kept with gen := x'.gen, walk := x'.ws }) ⟨{ hK'.1 with walkLen := hq.wlen, stamps := hq.stamps }, { hK'.2 with }⟩ _ _⟩, fun hA => ?_,
      Nat.le_trans hf hP.2.2.1, hP.2.2.2.1,
      ConLecheX86.Prove.Store.TabsZeroOK2.of_geom hP.2.2.2.2.1 hgr.tabs (wTGeom_two hgeo hq.tab.1.2).2.1
        (wTGeom_two hgeo hq.tab.1.2).2.2, hx.ctx.trans hP.2.2.2.2.2⟩
    have hW : ConLecheX86.F2.Prove.View.WholeM.WholeAcc M S B g.w := hP.2.1 hA
    refine ⟨StoreAcc2.of_grow hW.1 hgr, ?_, hW.2.2.1, keptAccW_walkM hW.2.2.2 hl⟩
    have ht := hacc hW.2.1
    rw [hS] at ht
    exact ht
  refine ⟨gNext O g x'.img x'.tv x'.gen x'.ws x'.f o' x'.num, ?_, ?_, hlo, hq.tab.1.2⟩
  · rw [vw_split O M i0 S B (withStW σ x'.st) _ env lo,
      qcells_congr (y := qxOf O i0 S B (withStW σ x'.st) (gNext O g x'.img x'.tv x'.gen x'.ws x'.f o' x'.num) env lo)
        hS hB rfl rfl he rfl hlim hhs rfl hwb rfl hlr rfl]
    refine entails_trans ?_ (pure_intro hP')
    show QCells _ ∗ (keptFr M S g.w.kept ∗
        ConLecheX86.Prove.F7.TowerCell S false ∗ O.cells S B σ g.o) ⊢
      QCells _ ∗ (keptFr M S g.w.kept ∗
        ConLecheX86.Prove.F7.TowerCell S false ∗ O.cells S B (withStW σ x'.st) o')
    exact sepConj_mono_right (sepConj_mono_right (sepConj_mono_right hoc))
  · exact ⟨hx, List.prefix_refl _, rfl, rfl, ConLecheX86.F2.Prove.F9.Arms.Whole.envGeom_refl _, Nat.le_refl _,
      fun _ _ => rfl, List.prefix_refl _,
      wTGeom_two hgeo hq.tab.1.2, keptGeom_walk hl, hgr.len, rfl, rfl, newAtW_refl O g, hog, ⟨hgr.tabs, hgr.keep⟩,
      ConLecheX86.F2.Prove.F9.IfaceWhole.fireNewW_of_off_eq O rfl,
      fun u hu _ => hgr.old u (show u < g.w.img.top from by rw [hP.1.1.top]; exact hu)⟩

theorem natOpFlags_of_pureW {S B : BitVec 64} {σ : St L2} {g : DG O}
    (hP : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g) :
    ∀ j' : Fin 15, (u64At g.w.img.us (ConLecheX86.Prove.F9.PinsC.hslot g.w.hs (27 + j'.val) + 4) >>> 32).toNat % 32 =
      8 + j'.val := by
  have hE : ConLecheX86.F2.Prove.F7.EnvOKW (fvW σ) σ.rs.store g.w.img g.w.env := hP.1.2.2.1
  have hH : ConLecheX86.Prove.View.HOKW (fvW σ) σ.rs.store g.w.hs := hP.1.2.2.2.1
  have hwf : σ.rs.store.WF := hP.1.1.wf
  intro j'
  have hwk_slot : ∀ k : WkN, ∀ sl : Nat,
      k.idx = sl →
      ConLecheX86.Prove.F9.PinsC.hslot g.w.hs sl = (fvW σ).wk.get k := by
    intro k sl hsl
    have := (hH.wk k).2
    rw [hsl] at this
    exact this
  have hnode : ∀ k : WkN, ∃ v, σ.rs.store.node? ((fvW σ).wk.get k) = some (.n v) := fun k => hE.wkN k
  have hbin : ∀ (op : ConLeche.Cached.NatBinOp) (k : WkN),
      ConLecheX86.Model.M3c.natBinOpOfH? (fvW σ) ((fvW σ).wk.get k) = some op →
      (u64At g.w.img.us ((fvW σ).wk.get k + 4) >>> 32).toNat % 32 = op.ctorIdx + 9 := by
    intro op k hop
    obtain ⟨v, hv⟩ := hnode k
    exact (hE.flagsX _ v hv op).mp hop
  have hne_wk : ∀ k1 k2 : WkN, k1.name ≠ k2.name → (fvW σ).wk.get k1 ≠ (fvW σ).wk.get k2 := fun k1 k2 hne heq =>
    hne (Option.some.inj ((heq ▸ hH.wkOK k1).symm.trans (hH.wkOK k2)))
  have hbin_of_wk : ∀ (k : WkN) (op : ConLeche.Cached.NatBinOp),
      k.name = op.name →
      ConLecheX86.Model.M3c.natBinOpOfH? (fvW σ) ((fvW σ).wk.get k) = some op := by
    intro k op hkn
    let opWk : ConLeche.Cached.NatBinOp → WkN
      | .add => .natAddName | .sub => .natSubName | .mul => .natMulName | .pow => .natPowName
      | .beq => .natBeqName | .ble => .natBleName | .div => .natDivName | .mod => .natModName
      | .gcd => .natGcdName | .land => .natLandName | .lor => .natLorName | .xor => .natXorName
      | .shiftLeft => .natShiftLeftName | .shiftRight => .natShiftRightName
    have hk_eq : (fvW σ).wk.get k = (fvW σ).wk.get (opWk op) := by
      have hopn : (opWk op).name = op.name := by cases op <;> rfl
      exact ConLecheX86.Link.decodeN_inj hwf (hH.wkOK k) (by rw [hkn, ← hopn]; exact hH.wkOK _)
    rw [hk_eq]
    cases op <;> (
      dsimp only [opWk]
      unfold ConLecheX86.Model.M3c.natBinOpOfH? ConLecheX86.Model.M3c.wkIs ConLecheX86.Model.nameIs
      repeat (first | rfl | (rw [beq_eq_false_iff_ne.mpr (hne_wk _ _ (by decide))]; simp only [Bool.false_eq_true, ↓reduceIte]) | (rw [beq_self_eq_true]; simp only [↓reduceIte])))
  rcases j' with ⟨j, hj⟩
  dsimp only
  match j, hj with
  | 0, _ =>
    rw [hwk_slot .natPredName 27 rfl]
    obtain ⟨v, hv⟩ := hnode .natPredName
    have hfl := (hE.flags _ v hv).1.mp (by
      simp only [ConLecheX86.Model.natOpNamesH, ConLecheX86.Model.nameIn, ConLecheX86.Model.nameIs,
        WkN.natOpNames, List.any_cons, beq_self_eq_true, Bool.true_or])
    have hnotbin : ∀ op : ConLeche.Cached.NatBinOp,
        ConLecheX86.Model.M3c.natBinOpOfH? (fvW σ) ((fvW σ).wk.get .natPredName) ≠ some op := by
      intro op hop
      have h1 : ConLecheX86.Model.M3c.natBinOpOfH? (fvW σ) ((fvW σ).wk.get .natPredName) = none := by
        unfold ConLecheX86.Model.M3c.natBinOpOfH? ConLecheX86.Model.M3c.wkIs ConLecheX86.Model.nameIs
        repeat (first | rfl | (rw [beq_eq_false_iff_ne.mpr (hne_wk _ _ (by decide))]; simp only [Bool.false_eq_true, ↓reduceIte]))
      rw [h1] at hop; cases hop
    have hne_ge9 : ∀ op : ConLeche.Cached.NatBinOp,
        (u64At g.w.img.us ((fvW σ).wk.get .natPredName + 4) >>> 32).toNat % 32 ≠ op.ctorIdx + 9 :=
      fun op heq => hnotbin op ((hE.flagsX _ v hv op).mpr heq)
    have hflag_eq : (u64At g.w.img.us ((fvW σ).wk.get .natPredName + 4) >>> 32).toNat % 32 =
        ConLecheX86.Prove.F7.flagNumW (u64At g.w.img.us ((fvW σ).wk.get .natPredName + 4)) := by
      rw [BitVec.toNat_ushiftRight, Nat.shiftRight_eq_div_pow]; rfl
    rw [hflag_eq] at hne_ge9 ⊢
    have h9 := hne_ge9 .add
    have h10 := hne_ge9 .sub
    have h11 := hne_ge9 .mul
    have h12 := hne_ge9 .pow
    have h13 := hne_ge9 .beq
    have h14 := hne_ge9 .ble
    simp only [ConLeche.Cached.NatBinOp.ctorIdx] at h9 h10 h11 h12 h13 h14
    lia
  | 1, _ => rw [hwk_slot .natAddName 28 rfl]; exact hbin .add .natAddName (hbin_of_wk .natAddName .add rfl)
  | 2, _ => rw [hwk_slot .natSubName 29 rfl]; exact hbin .sub .natSubName (hbin_of_wk .natSubName .sub rfl)
  | 3, _ => rw [hwk_slot .natMulName 30 rfl]; exact hbin .mul .natMulName (hbin_of_wk .natMulName .mul rfl)
  | 4, _ => rw [hwk_slot .natPowName 31 rfl]; exact hbin .pow .natPowName (hbin_of_wk .natPowName .pow rfl)
  | 5, _ => rw [hwk_slot .natBeqName 32 rfl]; exact hbin .beq .natBeqName (hbin_of_wk .natBeqName .beq rfl)
  | 6, _ => rw [hwk_slot .natBleName 33 rfl]; exact hbin .ble .natBleName (hbin_of_wk .natBleName .ble rfl)
  | 7, _ => rw [hwk_slot .natDivName 34 rfl]; exact hbin .div .natDivName (hbin_of_wk .natDivName .div rfl)
  | 8, _ => rw [hwk_slot .natModName 35 rfl]; exact hbin .mod .natModName (hbin_of_wk .natModName .mod rfl)
  | 9, _ => rw [hwk_slot .natGcdName 36 rfl]; exact hbin .gcd .natGcdName (hbin_of_wk .natGcdName .gcd rfl)
  | 10, _ => rw [hwk_slot .natLandName 37 rfl]; exact hbin .land .natLandName (hbin_of_wk .natLandName .land rfl)
  | 11, _ => rw [hwk_slot .natLorName 38 rfl]; exact hbin .lor .natLorName (hbin_of_wk .natLorName .lor rfl)
  | 12, _ => rw [hwk_slot .natXorName 39 rfl]; exact hbin .xor .natXorName (hbin_of_wk .natXorName .xor rfl)
  | 13, _ => rw [hwk_slot .natShiftLeftName 40 rfl]; exact hbin .shiftLeft .natShiftLeftName (hbin_of_wk .natShiftLeftName .shiftLeft rfl)
  | 14, _ => rw [hwk_slot .natShiftRightName 41 rfl]; exact hbin .shiftRight .natShiftRightName (hbin_of_wk .natShiftRightName .shiftRight rfl)

theorem close_markNatUncert
    (hO : ∀ (S B : BitVec 64) (σ σ' : St L2) (o : O.O),
      (Store.Ext σ.rs.store σ'.rs.store ∧ σ'.pst = σ.pst ∧ σ'.pins = σ.pins ∧ σ'.inl = σ.inl) →
        ∃ o' : O.O, O.grows σ o σ' o' ∧ (O.cells S B σ o ⊢ O.cells S B σ' o'))
    {i0 : StoreTImg} {S B : BitVec 64} {σ : St L2} {g : DG O}
    {env : Env} {lo : BitVec 64} (hP : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g) (hlo : LoOKW O g lo)
    (hgeo : wTGeom i0 g.w.tv) (x' : QX (TG i0)) (j : Nat) (hj : j < 7)
    (hc : CheckStep (qxOf O i0 S B σ g env lo) x') (hq : QRep x') :
    let N := ConLeche.natOpNames.getD j .anonymous
    let σ' : St L2 := { σ with env := σ.env.markNatUncert N }
    let x'' : QX (TG i0) := { x' with
      V := { x'.V with base := x'.V.base.markNatUncert N },
      env := x'.env.markNatUncert N,
      lr := ConLecheX86.Prove.View.setNatUncertBit x'.lr j }
    ∃ g' : DG O, (QCells x'' ∗ frW O M S B σ g ⊢ ConLecheX86.F2.Prove.F9.IfaceWholeM.VW O M S B σ' g') ∧
      GrowsW O σ g σ' g' ∧ LoOKW O g' lo ∧ wTGeom i0 g'.w.tv := by
  intro N σ' x''
  obtain ⟨hS, hB, -, himg, htv, -, -, he, hhs, hf, hlim, hwb, -, hlr⟩ := hc
  have hE : ConLecheX86.F2.Prove.F7.EnvOKW (fvW σ) σ.rs.store g.w.img g.w.env := hP.1.2.2.1
  have hH : ConLecheX86.Prove.View.HOKW (fvW σ) σ.rs.store g.w.hs := hP.1.2.2.2.1
  have hK : ConLecheX86.F2.Prove.View.WholeM.keptOKW M L2 (fvW σ) g.w.img g.w.kept σ.rs := hP.1.2.2.2.2
  have hl : x'.ws.length = g.w.kept.walk.length := hq.wlen.trans hK.1.walkLen.symm
  obtain ⟨o', hog, hoc⟩ := hO S B σ σ' g.o ⟨Store.Ext.refl _, rfl, rfl, rfl⟩
  let g0 := gNext O g g.w.img g.w.tv x'.gen x'.ws x'.f o' x'.num
  let g' : DG O := { g0 with w := { g0.w with kept := { g0.w.kept with lr := ConLecheX86.Prove.View.setNatUncertBit g.w.kept.lr j } } }
  have hE' : ConLecheX86.F2.Prove.F7.EnvOKW (fvW σ') σ.rs.store g.w.img g.w.env :=
    { hE with
      rep := { hE.rep with
        tables := by
          have ht := hE.rep.tables
          have htf : ConLecheX86.Prove.Env.tableOfK (fvW σ') g.w.env.ews g.w.env.off =
              ConLecheX86.Prove.Env.tableOfK (fvW σ) g.w.env.ews g.w.env.off := by
            funext k; unfold ConLecheX86.Prove.Env.tableOfK; rfl
          rw [htf]
          exact ht }
      envDec := by
        have hd := hE.envDec
        unfold ConLecheX86.Prove.F7.EnvDec EnvT.decode at hd ⊢
        simp only [fvW, EnvV.ofT, σ', EnvT.markNatUncert] at hd ⊢
        cases h1 : σ.env.consts.toList.mapM σ.rs.store.decCI <;>
          cases h2 : σ.env.tables.toList.mapM σ.rs.store.decPT <;>
          simp_all [Option.bind] }
  have hmap : (j = 0 ∧ N = ConLeche.natPredName) ∨ (j = 1 ∧ N = ConLeche.natAddName) ∨
      (j = 2 ∧ N = ConLeche.natSubName) ∨ (j = 3 ∧ N = ConLeche.natMulName) ∨
      (j = 4 ∧ N = ConLeche.natPowName) ∨ (j = 5 ∧ N = ConLeche.natBeqName) ∨
      (j = 6 ∧ N = ConLeche.natBleName) := by
    dsimp only [N]
    match j, hj with
    | 0, _ => exact Or.inl ⟨rfl, rfl⟩
    | 1, _ => exact Or.inr (Or.inl ⟨rfl, rfl⟩)
    | 2, _ => exact Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))
    | 3, _ => exact Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))
    | 4, _ => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))))
    | 5, _ => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))))
    | 6, _ => exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩)))))
  have hK' : ConLecheX86.F2.Prove.View.WholeM.keptOKW M L2 (fvW σ') g.w.img g'.w.kept σ.rs :=
    ConLecheX86.F2.Compose.Bridge.KeptNum.keptOK_setNum
      (fe := fvW σ')
      (k := { g.w.kept with gen := x'.gen, walk := x'.ws, lr := ConLecheX86.Prove.View.setNatUncertBit g.w.kept.lr j })
      ⟨{ hK.1 with walkLen := hq.wlen, stamps := hq.stamps },
       { hK.2 with
         lit := by
           refine ⟨⟨?_, ?_, ConLecheX86.Prove.View.NatUncertOK.markNatUncert_bit hK.2.lit.1.2.2 hmap⟩, ?_⟩
           · rw [ConLecheX86.Prove.View.setNatUncertBit_low _ _ 0 (by decide)]; exact hK.2.lit.1.1
           · rw [ConLecheX86.Prove.View.setNatUncertBit_low _ _ 1 (by decide),
                 ConLecheX86.Prove.View.setNatUncertBit_low _ _ 2 (by decide)]
             exact hK.2.lit.1.2.1
           · have hfld : ∀ k : Nat, k < 3 →
               ConLecheX86.Prove.Store.fld (ConLecheX86.Prove.View.setNatUncertBit g.w.kept.lr j) k 1 =
                 ConLecheX86.Prove.Store.fld g.w.kept.lr k 1 := by
               intro k hk
               have hm := ConLecheX86.Prove.View.setNatUncertBit_toNat_mod g.w.kept.lr j
               unfold ConLecheX86.Prove.Store.fld
               match k, hk with | 0, _ | 1, _ | 2, _ => omega
             exact ⟨by rw [hfld 0 (by decide)]; exact hK.2.lit.2.1,
                    by rw [hfld 1 (by decide)]; exact hK.2.lit.2.2.1,
                    by rw [hfld 2 (by decide)]; exact hK.2.lit.2.2.2⟩
         res := ConLecheX86.Prove.View.RBase.markNatUncert N hK.2.res
         lrHi := by rw [ConLecheX86.Prove.View.setNatUncertBit_toNat_mod]; exact hK.2.lrHi
         mem := ConLecheX86.F2.Prove.Kept.MemoTable.KeptTblOK.markNatUncert N hK.2.mem }⟩
      _ _
  have hH' : ConLecheX86.Prove.View.HOKW (fvW σ') σ'.rs.store g'.w.hs := ⟨hH.1, hH.2, hH.3⟩
  have hP' : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ' g' := by
    refine ⟨⟨hP.1.1, hP.1.2.1, hE', hH', hK'⟩, fun hA => ?_, Nat.le_trans hf hP.2.2.1, hP.2.2.2⟩
    have hW : ConLecheX86.F2.Prove.View.WholeM.WholeAcc M S B g.w := hP.2.1 hA
    have hwa := keptAccW_walkM (gen := x'.gen) (num := x'.num) hW.2.2.2 hl
    exact ⟨hW.1, hW.2.1, hW.2.2.1, by dsimp only [g', g0, gNext, ConLecheX86.F2.Prove.View.WholeM.keptAccW] at hwa ⊢; exact hwa⟩
  refine ⟨g', ?_, ?_, hlo, hgeo⟩
  · rw [vw_split O M i0 S B σ' g' (env.markNatUncert N) lo,
      qcells_congr (x := x'') (y := qxOf O i0 S B σ' g' (env.markNatUncert N) lo)
        hS hB himg htv he rfl hlim hhs rfl hwb rfl (by show ConLecheX86.Prove.View.setNatUncertBit x'.lr j = _; rw [hlr]; rfl) rfl]
    refine entails_trans ?_ (pure_intro hP')
    show QCells _ ∗ (keptFr M S g.w.kept ∗
        ConLecheX86.Prove.F7.TowerCell S false ∗ O.cells S B σ g.o) ⊢
      QCells _ ∗ (keptFr M S g'.w.kept ∗
        ConLecheX86.Prove.F7.TowerCell S false ∗ O.cells S B σ' o')
    exact sepConj_mono_right (sepConj_mono_right (sepConj_mono_right hoc))
  · exact ⟨ConLecheX86.Model.Store.Ext.refl _, List.prefix_refl _, rfl, rfl,
      ConLecheX86.F2.Prove.F9.Arms.Whole.envGeom_refl _, Nat.le_refl _,
      fun _ _ => rfl, List.prefix_refl _, ⟨rfl, rfl, rfl⟩, keptGeom_walk hl, rfl, rfl, rfl, newAtW_refl O g,
      hog, ConLecheX86.F2.Prove.F9.IfaceWhole.hotGeomW_refl _,
      ConLecheX86.F2.Prove.F9.IfaceWhole.fireNewW_of_off_eq O rfl,
      fun _ _ _ => rfl⟩

end View

section Inst

variable {L2 : Lim2} (M : LMap) (O : Outer L2) {rd : Parse.LineReader} {room : Parse.Room} {cap : Nat}
  {preB : ByteArray} (L : ConLecheX86.F2.Prove.F9.IfaceWhole.IfaceWholeLawsR L2 rd room cap preB)

/-- **`PinsCI.split` at `armsGeoM M O L i0` and `TG i0`**, from the outer areas' keep across a store step. -/
theorem split_geoM (hO : ConLecheX86.F2.Compose.OuterAll.KeepAcross O ConLecheX86.F2.Compose.OuterAll.PinsSame)
    (i0 : StoreTImg) :
    ∀ (S B : BitVec 64) (σ : DS (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).C)
      (g : (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).G) (lo : BitVec 64),
      (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).LoOK g lo →
      ConLecheX86.F2.Prove.F9.PinsC.VHeldR (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0) S B σ g →
      ∃ (x : QX (ConLecheX86.F2.Compose.Values.ArmsGeoM.TG i0)) (F : SepProp),
        ((ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).V S B σ g ⊢ QCells x ∗ F) ∧
        x.S = S ∧ x.B = B ∧
        x.st = ConLecheX86.F2.Prove.F9.Arms.stOR (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0) σ ∧
        x.V = (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).fv σ g ∧ x.lo = lo ∧
        QRep x ∧ ((ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).Acc S B → QAcc x) ∧
        (∀ x' : QX (ConLecheX86.F2.Compose.Values.ArmsGeoM.TG i0), CheckStep x x' → QRep x' →
          ∃ g', (QCells x' ∗ F ⊢ (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).V S B σ g') ∧
            (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).Grows σ g σ g' ∧
            (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).fv σ g' =
              (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).fv σ g ∧
            (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).LoOK g' lo) ∧
        (∀ x' : QX (ConLecheX86.F2.Compose.Values.ArmsGeoM.TG i0), MakeStep x x' → QRep x' →
          ∃ g', (QCells x' ∗ F ⊢ (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).V S B
              (ConLecheX86.F2.Prove.F9.PinsC.withStR (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0) σ
                x'.st) g') ∧
            (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).Grows σ g
              (ConLecheX86.F2.Prove.F9.PinsC.withStR (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0) σ
                x'.st) g' ∧
            (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).fv
                (ConLecheX86.F2.Prove.F9.PinsC.withStR (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0) σ
                  x'.st) g' =
              (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).fv σ g ∧
            (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0).LoOK g' lo) := by
  intro S B σ g lo hlo hv
  have hlo' : LoOKW O g lo ∧ wTGeom i0 (show DG O from g).w.tv := hlo
  have hP : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g := pureW_of_held O M hv
  obtain ⟨env, hokv⟩ := okv_of_pureW O M hP
  refine ⟨qxOf O i0 S B σ g env lo, frW O M S B σ g, ?_, rfl, rfl, rfl, rfl, rfl,
    qrep_of O M hP hlo'.1 hlo'.2 hokv, qacc_of O M hP, ?_, ?_⟩
  · show ConLecheX86.F2.Prove.F9.IfaceWholeM.VW O M S B σ g ⊢ _
    rw [vw_split O M i0 S B σ g env lo]
    exact pure_elim (fun _ => entails_refl _)
  · intro x' hc hq
    obtain ⟨g', h1, h2, h3, h4⟩ := close_check O M hP hlo'.1 hlo'.2 x' hc hq
    exact ⟨g', h1, h2, rfl, h3, h4⟩
  · intro x' hm hq
    obtain ⟨g', h1, h2, h3, h4⟩ := close_make O M hO hP hlo'.1 hlo'.2 x' hm hq
    exact ⟨g', h1, h2, rfl, h3, h4⟩

/-- **THE PINS' FACTS at the per-map `armsGeoM M O L i0` and `TG i0`** (`split`, the two liveness fields, `res`), from
the outer areas' keep across a store step alone; no bound of the map. -/
theorem pinsCI_geoM (hO : ConLecheX86.F2.Compose.OuterAll.KeepAcross O ConLecheX86.F2.Compose.OuterAll.PinsSame)
    (i0 : StoreTImg) :
    ConLecheX86.F2.Prove.F9.PinsC.PinsCIR (ConLecheX86.F2.Compose.Values.ArmsGeoM.armsGeoM M O L i0)
      (ConLecheX86.F2.Compose.Values.ArmsGeoM.TG i0) where
  split := split_geoM M O L hO i0
  live_mp := ConLecheX86.F2.Compose.Values.PinsCIWhole.live_mp_whole O L
  live_mpr := ConLecheX86.F2.Compose.Values.PinsCIWhole.live_mpr_whole O L
  res := fun _ _ _ _ hv env hokv _ => res_of_pureW O M (pureW_of_held O M hv) env hokv
  splitNatOp S B σ g lo hlo hv := by
    have hlo' : LoOKW O g lo ∧ wTGeom i0 (show DG O from g).w.tv := hlo
    have hP : ConLecheX86.F2.Prove.F9.IfaceWholeM.PureW O M S B σ g := pureW_of_held O M hv
    obtain ⟨env, hokv⟩ := okv_of_pureW O M hP
    refine ⟨qxOf O i0 S B σ g env lo, frW O M S B σ g, ?_, rfl, rfl, rfl, rfl, rfl,
      qrep_of O M hP hlo'.1 hlo'.2 hokv, qacc_of O M hP, natOpFlags_of_pureW O M hP, ?_, ?_⟩
    · show ConLecheX86.F2.Prove.F9.IfaceWholeM.VW O M S B σ g ⊢ _
      rw [vw_split O M i0 S B σ g env lo]
      exact pure_elim (fun _ => entails_refl _)
    · intro x' hc hq
      obtain ⟨g', h1, h2, h3, h4⟩ := close_check O M hP hlo'.1 hlo'.2 x' hc hq
      exact ⟨g', h1, h2, rfl, h3, h4⟩
    · intro x' j hj hc hq
      obtain ⟨g', h1, h2, h3, h4⟩ := close_markNatUncert O M hO hP hlo'.1 hlo'.2 x' j hj hc hq
      exact ⟨g', h1, h2, by dsimp only; rw [hc.2.2.2.2.2.1]; rfl, h3, h4⟩

end Inst

end ConLecheX86.F2.Compose.Values.PinsCIGeoM
