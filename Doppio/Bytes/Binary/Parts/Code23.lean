module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code23

The parts from 463 on, before 474, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code463 : Laid false labels text 178465 ConLecheX86.Text.Version37.fn.walk_wrap 178523 :=
  .of_fast binary_wf (by decide +kernel)

theorem code464 : Laid false labels text 178523 ConLecheX86.Text.Version37.fn.whnf 178897 :=
  .of_fast binary_wf (by decide +kernel)

theorem code465 : Laid false labels text 178897 ConLecheX86.Text.Version37.fn.whnf_core.seg0 179767 :=
  .of_fast binary_wf (by decide +kernel)

theorem code466 : Laid false labels text 179767 ConLecheX86.Text.Version37.fn.whnf_core.seg1 180655 :=
  .of_fast binary_wf (by decide +kernel)

theorem code467 : Laid false labels text 180655 ConLecheX86.Text.Version37.fn.whnf_core.seg2 181514 :=
  .of_fast binary_wf (by decide +kernel)

theorem code468 : Laid false labels text 181514 ConLecheX86.Text.Version37.fn.whnf_core.seg3 181574 :=
  .of_fast binary_wf (by decide +kernel)

theorem code469 : Laid false labels text 181574 ConLecheX86.Text.Version37.fn.wm_run.seg0 182508 :=
  .of_fast binary_wf (by decide +kernel)

theorem code470 : Laid false labels text 182508 ConLecheX86.Text.Version37.fn.wm_run.seg1 183525 :=
  .of_fast binary_wf (by decide +kernel)

theorem code471 : Laid false labels text 183525 ConLecheX86.Text.Version37.fn.wm_run.seg2 184575 :=
  .of_fast binary_wf (by decide +kernel)

theorem code472 : Laid false labels text 184575 ConLecheX86.Text.Version37.fn.wm_run.seg3 185540 :=
  .of_fast binary_wf (by decide +kernel)

theorem code473 : Laid false labels text 185540 ConLecheX86.Text.Version37.fn.wm_run.seg4 186485 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
