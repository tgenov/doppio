module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code25

The parts from 487 on, before 509, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code487 : Laid false labels text 193565 ConLecheX86.Text.Version37.fn.cap_tiers 193701 :=
  .of_fast binary_wf (by decide +kernel)

theorem code488 : Laid false labels text 193701 ConLecheX86.Text.Version37.fn.lp_mark 194062 :=
  .of_fast binary_wf (by decide +kernel)

theorem code489 : Laid false labels text 194062 ConLecheX86.Text.Version37.fn.pa_let 194385 :=
  .of_fast binary_wf (by decide +kernel)

theorem code490 : Laid false labels text 194385 ConLecheX86.Text.Version37.fn.lm_get 194469 :=
  .of_fast binary_wf (by decide +kernel)

theorem code491 : Laid false labels text 194469 ConLecheX86.Text.Version37.fn.lm_put 194555 :=
  .of_fast binary_wf (by decide +kernel)

theorem code492 : Laid false labels text 194555 ConLecheX86.Text.Version37.fn.ps_pick 194581 :=
  .of_fast binary_wf (by decide +kernel)

theorem code493 : Laid false labels text 194581 ConLecheX86.Text.Version37.fn.ps_hex 194719 :=
  .of_fast binary_wf (by decide +kernel)

theorem code494 : Laid false labels text 194719 ConLecheX86.Text.Version37.fn.st_mk_bytelit 194769 :=
  .of_fast binary_wf (by decide +kernel)

theorem code495 : Laid false labels text 194769 ConLecheX86.Text.Version37.fn.sg_cert 195008 :=
  .of_fast binary_wf (by decide +kernel)

theorem code496 : Laid false labels text 195008 ConLecheX86.Text.Version37.fn.sg_env 195266 :=
  .of_fast binary_wf (by decide +kernel)

theorem code497 : Laid false labels text 195266 ConLecheX86.Text.Version37.fn.sg_gates.seg0 196186 :=
  .of_fast binary_wf (by decide +kernel)

theorem code498 : Laid false labels text 196186 ConLecheX86.Text.Version37.fn.sg_gates.seg1 196259 :=
  .of_fast binary_wf (by decide +kernel)

theorem code499 : Laid false labels text 196259 ConLecheX86.Text.Version37.fn.decl_gate 196505 :=
  .of_fast binary_wf (by decide +kernel)

theorem code500 : Laid false labels text 196505 ConLecheX86.Text.Version37.fn.pn_data 196505 :=
  .of_fast binary_wf (by decide +kernel)

theorem code501 : Laid false labels text 196505 ConLecheX86.Text.Version37.fn.lpu 197310 :=
  .of_fast binary_wf (by decide +kernel)

theorem code502 : Laid false labels text 197310 ConLecheX86.Text.Version37.fn.dom_match 197899 :=
  .of_fast binary_wf (by decide +kernel)

theorem code503 : Laid false labels text 197899 ConLecheX86.Text.Version37.fn.dom_match_lv 198402 :=
  .of_fast binary_wf (by decide +kernel)

theorem code504 : Laid false labels text 198402 ConLecheX86.Text.Version37.fn.st_gen_var_ls 198627 :=
  .of_fast binary_wf (by decide +kernel)

theorem code505 : Laid false labels text 198627 ConLecheX86.Text.Version37.fn.inst_lparams_x.seg0 199543 :=
  .of_fast binary_wf (by decide +kernel)

theorem code506 : Laid false labels text 199543 ConLecheX86.Text.Version37.fn.inst_lparams_x.seg1 200292 :=
  .of_fast binary_wf (by decide +kernel)

theorem code507 : Laid false labels text 200292 ConLecheX86.Text.Version37.fn.dom_match_go0 200450 :=
  .of_fast binary_wf (by decide +kernel)

theorem code508 : Laid false labels text 200450 ConLecheX86.Text.Version37.fn.lpu2 201196 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
