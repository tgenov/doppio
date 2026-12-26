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

theorem code463 : Laid false labels text 178582 ConLecheX86.Text.Version37.fn.walk_wrap 178640 :=
  .of_fast binary_wf (by decide +kernel)

theorem code464 : Laid false labels text 178640 ConLecheX86.Text.Version37.fn.whnf 179014 :=
  .of_fast binary_wf (by decide +kernel)

theorem code465 : Laid false labels text 179014 ConLecheX86.Text.Version37.fn.whnf_core.seg0 179884 :=
  .of_fast binary_wf (by decide +kernel)

theorem code466 : Laid false labels text 179884 ConLecheX86.Text.Version37.fn.whnf_core.seg1 180772 :=
  .of_fast binary_wf (by decide +kernel)

theorem code467 : Laid false labels text 180772 ConLecheX86.Text.Version37.fn.whnf_core.seg2 181631 :=
  .of_fast binary_wf (by decide +kernel)

theorem code468 : Laid false labels text 181631 ConLecheX86.Text.Version37.fn.whnf_core.seg3 181691 :=
  .of_fast binary_wf (by decide +kernel)

theorem code469 : Laid false labels text 181691 ConLecheX86.Text.Version37.fn.wm_run.seg0 182625 :=
  .of_fast binary_wf (by decide +kernel)

theorem code470 : Laid false labels text 182625 ConLecheX86.Text.Version37.fn.wm_run.seg1 183642 :=
  .of_fast binary_wf (by decide +kernel)

theorem code471 : Laid false labels text 183642 ConLecheX86.Text.Version37.fn.wm_run.seg2 184692 :=
  .of_fast binary_wf (by decide +kernel)

theorem code472 : Laid false labels text 184692 ConLecheX86.Text.Version37.fn.wm_run.seg3 185657 :=
  .of_fast binary_wf (by decide +kernel)

theorem code473 : Laid false labels text 185657 ConLecheX86.Text.Version37.fn.wm_run.seg4 186602 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
