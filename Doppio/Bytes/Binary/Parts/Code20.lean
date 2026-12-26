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

theorem code391 : Laid false labels text 155779 ConLecheX86.Text.Version37.fn.ps_plain.seg14 156929 :=
  .of_fast binary_wf (by decide +kernel)

theorem code392 : Laid false labels text 156929 ConLecheX86.Text.Version37.fn.ps_plain.seg15 158071 :=
  .of_fast binary_wf (by decide +kernel)

theorem code393 : Laid false labels text 158071 ConLecheX86.Text.Version37.fn.ps_plain.seg16 158548 :=
  .of_fast binary_wf (by decide +kernel)

theorem code394 : Laid false labels text 158548 ConLecheX86.Text.Version37.fn.ps_nat 158864 :=
  .of_fast binary_wf (by decide +kernel)

theorem code395 : Laid false labels text 158864 ConLecheX86.Text.Version37.fn.ps_skip_ws 158894 :=
  .of_fast binary_wf (by decide +kernel)

theorem code396 : Laid false labels text 158894 ConLecheX86.Text.Version37.fn.ps_str.seg0 159892 :=
  .of_fast binary_wf (by decide +kernel)

theorem code397 : Laid false labels text 159892 ConLecheX86.Text.Version37.fn.ps_str.seg1 160131 :=
  .of_fast binary_wf (by decide +kernel)

theorem code398 : Laid false labels text 160131 ConLecheX86.Text.Version37.fn.pv_alls 160210 :=
  .of_fast binary_wf (by decide +kernel)

theorem code399 : Laid false labels text 160210 ConLecheX86.Text.Version37.fn.pv_ctors 160454 :=
  .of_fast binary_wf (by decide +kernel)

theorem code400 : Laid false labels text 160454 ConLecheX86.Text.Version37.fn.pv_flags 160519 :=
  .of_fast binary_wf (by decide +kernel)

theorem code401 : Laid false labels text 160519 ConLecheX86.Text.Version37.fn.pv_flat 160688 :=
  .of_fast binary_wf (by decide +kernel)

theorem code402 : Laid false labels text 160688 ConLecheX86.Text.Version37.fn.pv_names_eq 160732 :=
  .of_fast binary_wf (by decide +kernel)

theorem code403 : Laid false labels text 160732 ConLecheX86.Text.Version37.fn.pv_nparams 160772 :=
  .of_fast binary_wf (by decide +kernel)

theorem code404 : Laid false labels text 160772 ConLecheX86.Text.Version37.fn.pv_recs 161044 :=
  .of_fast binary_wf (by decide +kernel)

theorem code405 : Laid false labels text 161044 ConLecheX86.Text.Version37.fn.pv_tele 161091 :=
  .of_fast binary_wf (by decide +kernel)

theorem code406 : Laid false labels text 161091 ConLecheX86.Text.Version37.fn.pv_unsafe 161121 :=
  .of_fast binary_wf (by decide +kernel)

theorem code407 : Laid false labels text 161121 ConLecheX86.Text.Version37.fn.quick_defeq 161449 :=
  .of_fast binary_wf (by decide +kernel)

theorem code408 : Laid false labels text 161449 ConLecheX86.Text.Version37.fn.quot_form_ok 161622 :=
  .of_fast binary_wf (by decide +kernel)

theorem code409 : Laid false labels text 161622 ConLecheX86.Text.Version37.fn.quot_pin_hit 161870 :=
  .of_fast binary_wf (by decide +kernel)

theorem code410 : Laid false labels text 161870 ConLecheX86.Text.Version37.fn.quot_preds_ok 161993 :=
  .of_fast binary_wf (by decide +kernel)

theorem code411 : Laid false labels text 161993 ConLecheX86.Text.Version37.fn.rec_eta_cert 162250 :=
  .of_fast binary_wf (by decide +kernel)

theorem code412 : Laid false labels text 162250 ConLecheX86.Text.Version37.fn.rec_eta_tele 162472 :=
  .of_fast binary_wf (by decide +kernel)

theorem code413 : Laid false labels text 162472 ConLecheX86.Text.Version37.fn.reduce_nat 162883 :=
  .of_fast binary_wf (by decide +kernel)

theorem code414 : Laid false labels text 162883 ConLecheX86.Text.Version37.fn.reduce_byte 163157 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
