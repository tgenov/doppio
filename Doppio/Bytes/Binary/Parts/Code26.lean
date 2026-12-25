module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code26

The parts from 509 on, before 522, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code509 : Laid false labels text 201196 ConLecheX86.Text.Version37.fn.pwm_put 201302 :=
  .of_fast binary_wf (by decide +kernel)

theorem code510 : Laid false labels text 201302 ConLecheX86.Text.Version37.fn.pa_gap 201314 :=
  .of_fast binary_wf (by decide +kernel)

theorem code511 : Laid false labels text 201314 ConLecheX86.Text.Version37.fn.ps_id 202194 :=
  .of_fast binary_wf (by decide +kernel)

theorem code512 : Laid false labels text 202194 ConLecheX86.Text.Version37.fn.wm_head 202822 :=
  .of_fast binary_wf (by decide +kernel)

theorem code513 : Laid false labels text 202822 ConLecheX86.Text.Version37.fn.res_mark 203143 :=
  .of_fast binary_wf (by decide +kernel)

theorem code514 : Laid false labels text 203143 ConLecheX86.Text.Version37.fn.cap_again.seg0 204192 :=
  .of_fast binary_wf (by decide +kernel)

theorem code515 : Laid false labels text 204192 ConLecheX86.Text.Version37.fn.cap_again.seg1 204829 :=
  .of_fast binary_wf (by decide +kernel)

theorem code516 : Laid false labels text 204829 ConLecheX86.Text.Version37.fn.cap_zero_side 205535 :=
  .of_fast binary_wf (by decide +kernel)

theorem code517 : Laid false labels text 205535 ConLecheX86.Text.Version37.fn.pa_byteval 205646 :=
  .of_fast binary_wf (by decide +kernel)

theorem code518 : Laid false labels text 205646 ConLecheX86.Text.Version37.fn.pa_decl 206403 :=
  .of_fast binary_wf (by decide +kernel)

theorem code519 : Laid false labels text 206403 ConLecheX86.Text.Version37.fn.ps_lines.seg0 208021 :=
  .of_fast binary_wf (by decide +kernel)

theorem code520 : Laid false labels text 208021 ConLecheX86.Text.Version37.fn.ps_lines.seg1 209107 :=
  .of_fast binary_wf (by decide +kernel)

theorem code521 : Laid false labels text 209107 ConLecheX86.Text.Version37.fn.ps_lines.seg2 210270 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
