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

theorem code509 : Laid false labels text 201347 ConLecheX86.Text.Version37.fn.pwm_put 201453 :=
  .of_fast binary_wf (by decide +kernel)

theorem code510 : Laid false labels text 201453 ConLecheX86.Text.Version37.fn.pa_gap 201465 :=
  .of_fast binary_wf (by decide +kernel)

theorem code511 : Laid false labels text 201465 ConLecheX86.Text.Version37.fn.ps_id 202345 :=
  .of_fast binary_wf (by decide +kernel)

theorem code512 : Laid false labels text 202345 ConLecheX86.Text.Version37.fn.wm_head 202973 :=
  .of_fast binary_wf (by decide +kernel)

theorem code513 : Laid false labels text 202973 ConLecheX86.Text.Version37.fn.res_mark 203294 :=
  .of_fast binary_wf (by decide +kernel)

theorem code514 : Laid false labels text 203294 ConLecheX86.Text.Version37.fn.cap_again.seg0 204343 :=
  .of_fast binary_wf (by decide +kernel)

theorem code515 : Laid false labels text 204343 ConLecheX86.Text.Version37.fn.cap_again.seg1 204980 :=
  .of_fast binary_wf (by decide +kernel)

theorem code516 : Laid false labels text 204980 ConLecheX86.Text.Version37.fn.cap_zero_side 205686 :=
  .of_fast binary_wf (by decide +kernel)

theorem code517 : Laid false labels text 205686 ConLecheX86.Text.Version37.fn.pa_byteval 205797 :=
  .of_fast binary_wf (by decide +kernel)

theorem code518 : Laid false labels text 205797 ConLecheX86.Text.Version37.fn.pa_decl 206554 :=
  .of_fast binary_wf (by decide +kernel)

theorem code519 : Laid false labels text 206554 ConLecheX86.Text.Version37.fn.ps_lines.seg0 208172 :=
  .of_fast binary_wf (by decide +kernel)

theorem code520 : Laid false labels text 208172 ConLecheX86.Text.Version37.fn.ps_lines.seg1 209258 :=
  .of_fast binary_wf (by decide +kernel)

theorem code521 : Laid false labels text 209258 ConLecheX86.Text.Version37.fn.ps_lines.seg2 210421 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
