module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code21

The parts from 415 on, before 444, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code415 : Laid false labels text 163157 ConLecheX86.Text.Version37.fn.reduce_pin 163493 :=
  .of_fast binary_wf (by decide +kernel)

theorem code416 : Laid false labels text 163493 ConLecheX86.Text.Version37.fn.reduce_proj.seg0 164349 :=
  .of_fast binary_wf (by decide +kernel)

theorem code417 : Laid false labels text 164349 ConLecheX86.Text.Version37.fn.reduce_proj.seg1 164610 :=
  .of_fast binary_wf (by decide +kernel)

theorem code418 : Laid false labels text 164610 ConLecheX86.Text.Version37.fn.res_walk 164961 :=
  .of_fast binary_wf (by decide +kernel)

theorem code419 : Laid false labels text 164961 ConLecheX86.Text.Version37.fn.rule_body_at 165143 :=
  .of_fast binary_wf (by decide +kernel)

theorem code420 : Laid false labels text 165143 ConLecheX86.Text.Version37.fn.rule_get 165223 :=
  .of_fast binary_wf (by decide +kernel)

theorem code421 : Laid false labels text 165223 ConLecheX86.Text.Version37.fn.rule_put 165305 :=
  .of_fast binary_wf (by decide +kernel)

theorem code422 : Laid false labels text 165305 ConLecheX86.Text.Version37.fn.spine 165376 :=
  .of_fast binary_wf (by decide +kernel)

theorem code423 : Laid false labels text 165376 ConLecheX86.Text.Version37.fn.st_gen_fix 166110 :=
  .of_fast binary_wf (by decide +kernel)

theorem code424 : Laid false labels text 166110 ConLecheX86.Text.Version37.fn.st_gen_var 166696 :=
  .of_fast binary_wf (by decide +kernel)

theorem code425 : Laid false labels text 166696 ConLecheX86.Text.Version37.fn.st_intern_str 166913 :=
  .of_fast binary_wf (by decide +kernel)

theorem code426 : Laid false labels text 166913 ConLecheX86.Text.Version37.fn.st_mk_app 167596 :=
  .of_fast binary_wf (by decide +kernel)

theorem code427 : Laid false labels text 167596 ConLecheX86.Text.Version37.fn.st_mk_bignat 167771 :=
  .of_fast binary_wf (by decide +kernel)

theorem code428 : Laid false labels text 167771 ConLecheX86.Text.Version37.fn.st_mk_bvar 167959 :=
  .of_fast binary_wf (by decide +kernel)

theorem code429 : Laid false labels text 167959 ConLecheX86.Text.Version37.fn.st_mk_const 168370 :=
  .of_fast binary_wf (by decide +kernel)

theorem code430 : Laid false labels text 168370 ConLecheX86.Text.Version37.fn.st_mk_fvar 168802 :=
  .of_fast binary_wf (by decide +kernel)

theorem code431 : Laid false labels text 168802 ConLecheX86.Text.Version37.fn.st_mk_lam 169258 :=
  .of_fast binary_wf (by decide +kernel)

theorem code432 : Laid false labels text 169258 ConLecheX86.Text.Version37.fn.st_mk_let 169969 :=
  .of_fast binary_wf (by decide +kernel)

theorem code433 : Laid false labels text 169969 ConLecheX86.Text.Version37.fn.st_mk_limax 170007 :=
  .of_fast binary_wf (by decide +kernel)

theorem code434 : Laid false labels text 170007 ConLecheX86.Text.Version37.fn.st_mk_llist 170667 :=
  .of_fast binary_wf (by decide +kernel)

theorem code435 : Laid false labels text 170667 ConLecheX86.Text.Version37.fn.st_mk_lmax 170705 :=
  .of_fast binary_wf (by decide +kernel)

theorem code436 : Laid false labels text 170705 ConLecheX86.Text.Version37.fn.st_mk_lparam 170729 :=
  .of_fast binary_wf (by decide +kernel)

theorem code437 : Laid false labels text 170729 ConLecheX86.Text.Version37.fn.st_mk_lsucc 170759 :=
  .of_fast binary_wf (by decide +kernel)

theorem code438 : Laid false labels text 170759 ConLecheX86.Text.Version37.fn.st_mk_lzero 170777 :=
  .of_fast binary_wf (by decide +kernel)

theorem code439 : Laid false labels text 170777 ConLecheX86.Text.Version37.fn.st_mk_nanon 170800 :=
  .of_fast binary_wf (by decide +kernel)

theorem code440 : Laid false labels text 170800 ConLecheX86.Text.Version37.fn.st_mk_natlit 170835 :=
  .of_fast binary_wf (by decide +kernel)

theorem code441 : Laid false labels text 170835 ConLecheX86.Text.Version37.fn.st_mk_nnum 170864 :=
  .of_fast binary_wf (by decide +kernel)

theorem code442 : Laid false labels text 170864 ConLecheX86.Text.Version37.fn.st_mk_nstr 170887 :=
  .of_fast binary_wf (by decide +kernel)

theorem code443 : Laid false labels text 170887 ConLecheX86.Text.Version37.fn.st_mk_pi 171343 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
