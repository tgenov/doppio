module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code24

The parts from 474 on, before 487, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code474 : Laid false labels text 186602 ConLecheX86.Text.Version37.fn.wm_run.seg5 187572 :=
  .of_fast binary_wf (by decide +kernel)

theorem code475 : Laid false labels text 187572 ConLecheX86.Text.Version37.fn.wm_run.seg6 188416 :=
  .of_fast binary_wf (by decide +kernel)

theorem code476 : Laid false labels text 188416 ConLecheX86.Text.Version37.fn.wm_run.seg7 188463 :=
  .of_fast binary_wf (by decide +kernel)

theorem code477 : Laid false labels text 188463 ConLecheX86.Text.Version37.fn.wm_iota.seg0 189381 :=
  .of_fast binary_wf (by decide +kernel)

theorem code478 : Laid false labels text 189381 ConLecheX86.Text.Version37.fn.wm_iota.seg1 189467 :=
  .of_fast binary_wf (by decide +kernel)

theorem code479 : Laid false labels text 189467 ConLecheX86.Text.Version37.fn.wscoped 189870 :=
  .of_fast binary_wf (by decide +kernel)

theorem code480 : Laid false labels text 189870 ConLecheX86.Text.Version37.fn.cap_bvar_sweep 189917 :=
  .of_fast binary_wf (by decide +kernel)

theorem code481 : Laid false labels text 189917 ConLecheX86.Text.Version37.fn.cap_flush 190043 :=
  .of_fast binary_wf (by decide +kernel)

theorem code482 : Laid false labels text 190043 ConLecheX86.Text.Version37.fn.cap_promote.seg0 190754 :=
  .of_fast binary_wf (by decide +kernel)

theorem code483 : Laid false labels text 190754 ConLecheX86.Text.Version37.fn.cap_promote.seg1 191632 :=
  .of_fast binary_wf (by decide +kernel)

theorem code484 : Laid false labels text 191632 ConLecheX86.Text.Version37.fn.cap_promote.seg2 192000 :=
  .of_fast binary_wf (by decide +kernel)

theorem code485 : Laid false labels text 192000 ConLecheX86.Text.Version37.fn.cap_rehash.seg0 192992 :=
  .of_fast binary_wf (by decide +kernel)

theorem code486 : Laid false labels text 192992 ConLecheX86.Text.Version37.fn.cap_rehash.seg1 193682 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
