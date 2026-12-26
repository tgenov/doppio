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

theorem code487 : Laid false labels text 193682 ConLecheX86.Text.Version37.fn.cap_tiers 193818 :=
  .of_fast binary_wf (by decide +kernel)

theorem code488 : Laid false labels text 193818 ConLecheX86.Text.Version37.fn.lp_mark 194179 :=
  .of_fast binary_wf (by decide +kernel)

theorem code489 : Laid false labels text 194179 ConLecheX86.Text.Version37.fn.pa_let 194502 :=
  .of_fast binary_wf (by decide +kernel)

theorem code490 : Laid false labels text 194502 ConLecheX86.Text.Version37.fn.lm_get 194586 :=
  .of_fast binary_wf (by decide +kernel)

theorem code491 : Laid false labels text 194586 ConLecheX86.Text.Version37.fn.lm_put 194672 :=
  .of_fast binary_wf (by decide +kernel)

theorem code492 : Laid false labels text 194672 ConLecheX86.Text.Version37.fn.ps_pick 194698 :=
  .of_fast binary_wf (by decide +kernel)

theorem code493 : Laid false labels text 194698 ConLecheX86.Text.Version37.fn.ps_hex 194836 :=
  .of_fast binary_wf (by decide +kernel)

theorem code494 : Laid false labels text 194836 ConLecheX86.Text.Version37.fn.st_mk_bytelit 194886 :=
  .of_fast binary_wf (by decide +kernel)

theorem code495 : Laid false labels text 194886 ConLecheX86.Text.Version37.fn.sg_cert 195125 :=
  .of_fast binary_wf (by decide +kernel)

theorem code496 : Laid false labels text 195125 ConLecheX86.Text.Version37.fn.sg_env 195400 :=
  .of_fast binary_wf (by decide +kernel)

theorem code497 : Laid false labels text 195400 ConLecheX86.Text.Version37.fn.sg_gates.seg0 196329 :=
  .of_fast binary_wf (by decide +kernel)

theorem code498 : Laid false labels text 196329 ConLecheX86.Text.Version37.fn.sg_gates.seg1 196410 :=
  .of_fast binary_wf (by decide +kernel)

theorem code499 : Laid false labels text 196410 ConLecheX86.Text.Version37.fn.decl_gate 196656 :=
  .of_fast binary_wf (by decide +kernel)

theorem code500 : Laid false labels text 196656 ConLecheX86.Text.Version37.fn.pn_data 196656 :=
  .of_fast binary_wf (by decide +kernel)

theorem code501 : Laid false labels text 196656 ConLecheX86.Text.Version37.fn.lpu 197461 :=
  .of_fast binary_wf (by decide +kernel)

theorem code502 : Laid false labels text 197461 ConLecheX86.Text.Version37.fn.dom_match 198050 :=
  .of_fast binary_wf (by decide +kernel)

theorem code503 : Laid false labels text 198050 ConLecheX86.Text.Version37.fn.dom_match_lv 198553 :=
  .of_fast binary_wf (by decide +kernel)

theorem code504 : Laid false labels text 198553 ConLecheX86.Text.Version37.fn.st_gen_var_ls 198778 :=
  .of_fast binary_wf (by decide +kernel)

theorem code505 : Laid false labels text 198778 ConLecheX86.Text.Version37.fn.inst_lparams_x.seg0 199694 :=
  .of_fast binary_wf (by decide +kernel)

theorem code506 : Laid false labels text 199694 ConLecheX86.Text.Version37.fn.inst_lparams_x.seg1 200443 :=
  .of_fast binary_wf (by decide +kernel)

theorem code507 : Laid false labels text 200443 ConLecheX86.Text.Version37.fn.dom_match_go0 200601 :=
  .of_fast binary_wf (by decide +kernel)

theorem code508 : Laid false labels text 200601 ConLecheX86.Text.Version37.fn.lpu2 201347 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
