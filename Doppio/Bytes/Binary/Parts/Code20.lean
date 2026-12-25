module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code20

The parts from 391 on, before 415, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code391 : Laid false labels text 155684 ConLecheX86.Text.Version37.fn.ps_plain.seg14 156834 :=
  .of_fast binary_wf (by decide +kernel)

theorem code392 : Laid false labels text 156834 ConLecheX86.Text.Version37.fn.ps_plain.seg15 157976 :=
  .of_fast binary_wf (by decide +kernel)

theorem code393 : Laid false labels text 157976 ConLecheX86.Text.Version37.fn.ps_plain.seg16 158453 :=
  .of_fast binary_wf (by decide +kernel)

theorem code394 : Laid false labels text 158453 ConLecheX86.Text.Version37.fn.ps_nat 158769 :=
  .of_fast binary_wf (by decide +kernel)

theorem code395 : Laid false labels text 158769 ConLecheX86.Text.Version37.fn.ps_skip_ws 158799 :=
  .of_fast binary_wf (by decide +kernel)

theorem code396 : Laid false labels text 158799 ConLecheX86.Text.Version37.fn.ps_str.seg0 159797 :=
  .of_fast binary_wf (by decide +kernel)

theorem code397 : Laid false labels text 159797 ConLecheX86.Text.Version37.fn.ps_str.seg1 160036 :=
  .of_fast binary_wf (by decide +kernel)

theorem code398 : Laid false labels text 160036 ConLecheX86.Text.Version37.fn.pv_alls 160115 :=
  .of_fast binary_wf (by decide +kernel)

theorem code399 : Laid false labels text 160115 ConLecheX86.Text.Version37.fn.pv_ctors 160359 :=
  .of_fast binary_wf (by decide +kernel)

theorem code400 : Laid false labels text 160359 ConLecheX86.Text.Version37.fn.pv_flags 160424 :=
  .of_fast binary_wf (by decide +kernel)

theorem code401 : Laid false labels text 160424 ConLecheX86.Text.Version37.fn.pv_flat 160593 :=
  .of_fast binary_wf (by decide +kernel)

theorem code402 : Laid false labels text 160593 ConLecheX86.Text.Version37.fn.pv_names_eq 160637 :=
  .of_fast binary_wf (by decide +kernel)

theorem code403 : Laid false labels text 160637 ConLecheX86.Text.Version37.fn.pv_nparams 160677 :=
  .of_fast binary_wf (by decide +kernel)

theorem code404 : Laid false labels text 160677 ConLecheX86.Text.Version37.fn.pv_recs 160949 :=
  .of_fast binary_wf (by decide +kernel)

theorem code405 : Laid false labels text 160949 ConLecheX86.Text.Version37.fn.pv_tele 160996 :=
  .of_fast binary_wf (by decide +kernel)

theorem code406 : Laid false labels text 160996 ConLecheX86.Text.Version37.fn.pv_unsafe 161026 :=
  .of_fast binary_wf (by decide +kernel)

theorem code407 : Laid false labels text 161026 ConLecheX86.Text.Version37.fn.quick_defeq 161354 :=
  .of_fast binary_wf (by decide +kernel)

theorem code408 : Laid false labels text 161354 ConLecheX86.Text.Version37.fn.quot_form_ok 161527 :=
  .of_fast binary_wf (by decide +kernel)

theorem code409 : Laid false labels text 161527 ConLecheX86.Text.Version37.fn.quot_pin_hit 161775 :=
  .of_fast binary_wf (by decide +kernel)

theorem code410 : Laid false labels text 161775 ConLecheX86.Text.Version37.fn.quot_preds_ok 161898 :=
  .of_fast binary_wf (by decide +kernel)

theorem code411 : Laid false labels text 161898 ConLecheX86.Text.Version37.fn.rec_eta_cert 162155 :=
  .of_fast binary_wf (by decide +kernel)

theorem code412 : Laid false labels text 162155 ConLecheX86.Text.Version37.fn.rec_eta_tele 162377 :=
  .of_fast binary_wf (by decide +kernel)

theorem code413 : Laid false labels text 162377 ConLecheX86.Text.Version37.fn.reduce_nat 162766 :=
  .of_fast binary_wf (by decide +kernel)

theorem code414 : Laid false labels text 162766 ConLecheX86.Text.Version37.fn.reduce_byte 163040 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
