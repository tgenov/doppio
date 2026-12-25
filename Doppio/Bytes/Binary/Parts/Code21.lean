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

theorem code415 : Laid false labels text 163040 ConLecheX86.Text.Version37.fn.reduce_pin 163376 :=
  .of_fast binary_wf (by decide +kernel)

theorem code416 : Laid false labels text 163376 ConLecheX86.Text.Version37.fn.reduce_proj.seg0 164232 :=
  .of_fast binary_wf (by decide +kernel)

theorem code417 : Laid false labels text 164232 ConLecheX86.Text.Version37.fn.reduce_proj.seg1 164493 :=
  .of_fast binary_wf (by decide +kernel)

theorem code418 : Laid false labels text 164493 ConLecheX86.Text.Version37.fn.res_walk 164844 :=
  .of_fast binary_wf (by decide +kernel)

theorem code419 : Laid false labels text 164844 ConLecheX86.Text.Version37.fn.rule_body_at 165026 :=
  .of_fast binary_wf (by decide +kernel)

theorem code420 : Laid false labels text 165026 ConLecheX86.Text.Version37.fn.rule_get 165106 :=
  .of_fast binary_wf (by decide +kernel)

theorem code421 : Laid false labels text 165106 ConLecheX86.Text.Version37.fn.rule_put 165188 :=
  .of_fast binary_wf (by decide +kernel)

theorem code422 : Laid false labels text 165188 ConLecheX86.Text.Version37.fn.spine 165259 :=
  .of_fast binary_wf (by decide +kernel)

theorem code423 : Laid false labels text 165259 ConLecheX86.Text.Version37.fn.st_gen_fix 165993 :=
  .of_fast binary_wf (by decide +kernel)

theorem code424 : Laid false labels text 165993 ConLecheX86.Text.Version37.fn.st_gen_var 166579 :=
  .of_fast binary_wf (by decide +kernel)

theorem code425 : Laid false labels text 166579 ConLecheX86.Text.Version37.fn.st_intern_str 166796 :=
  .of_fast binary_wf (by decide +kernel)

theorem code426 : Laid false labels text 166796 ConLecheX86.Text.Version37.fn.st_mk_app 167479 :=
  .of_fast binary_wf (by decide +kernel)

theorem code427 : Laid false labels text 167479 ConLecheX86.Text.Version37.fn.st_mk_bignat 167654 :=
  .of_fast binary_wf (by decide +kernel)

theorem code428 : Laid false labels text 167654 ConLecheX86.Text.Version37.fn.st_mk_bvar 167842 :=
  .of_fast binary_wf (by decide +kernel)

theorem code429 : Laid false labels text 167842 ConLecheX86.Text.Version37.fn.st_mk_const 168253 :=
  .of_fast binary_wf (by decide +kernel)

theorem code430 : Laid false labels text 168253 ConLecheX86.Text.Version37.fn.st_mk_fvar 168685 :=
  .of_fast binary_wf (by decide +kernel)

theorem code431 : Laid false labels text 168685 ConLecheX86.Text.Version37.fn.st_mk_lam 169141 :=
  .of_fast binary_wf (by decide +kernel)

theorem code432 : Laid false labels text 169141 ConLecheX86.Text.Version37.fn.st_mk_let 169852 :=
  .of_fast binary_wf (by decide +kernel)

theorem code433 : Laid false labels text 169852 ConLecheX86.Text.Version37.fn.st_mk_limax 169890 :=
  .of_fast binary_wf (by decide +kernel)

theorem code434 : Laid false labels text 169890 ConLecheX86.Text.Version37.fn.st_mk_llist 170550 :=
  .of_fast binary_wf (by decide +kernel)

theorem code435 : Laid false labels text 170550 ConLecheX86.Text.Version37.fn.st_mk_lmax 170588 :=
  .of_fast binary_wf (by decide +kernel)

theorem code436 : Laid false labels text 170588 ConLecheX86.Text.Version37.fn.st_mk_lparam 170612 :=
  .of_fast binary_wf (by decide +kernel)

theorem code437 : Laid false labels text 170612 ConLecheX86.Text.Version37.fn.st_mk_lsucc 170642 :=
  .of_fast binary_wf (by decide +kernel)

theorem code438 : Laid false labels text 170642 ConLecheX86.Text.Version37.fn.st_mk_lzero 170660 :=
  .of_fast binary_wf (by decide +kernel)

theorem code439 : Laid false labels text 170660 ConLecheX86.Text.Version37.fn.st_mk_nanon 170683 :=
  .of_fast binary_wf (by decide +kernel)

theorem code440 : Laid false labels text 170683 ConLecheX86.Text.Version37.fn.st_mk_natlit 170718 :=
  .of_fast binary_wf (by decide +kernel)

theorem code441 : Laid false labels text 170718 ConLecheX86.Text.Version37.fn.st_mk_nnum 170747 :=
  .of_fast binary_wf (by decide +kernel)

theorem code442 : Laid false labels text 170747 ConLecheX86.Text.Version37.fn.st_mk_nstr 170770 :=
  .of_fast binary_wf (by decide +kernel)

theorem code443 : Laid false labels text 170770 ConLecheX86.Text.Version37.fn.st_mk_pi 171226 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
