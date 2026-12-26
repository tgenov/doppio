module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code10

The parts from 204 on, before 213, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code204 : Laid false labels text 74689 ConLecheX86.Text.Version37.fn.inst_rev_m.seg1 75709 :=
  .of_fast binary_wf (by decide +kernel)

theorem code205 : Laid false labels text 75709 ConLecheX86.Text.Version37.fn.inst_rev_m.seg2 76614 :=
  .of_fast binary_wf (by decide +kernel)

theorem code206 : Laid false labels text 76614 ConLecheX86.Text.Version37.fn.inst_rev_m.seg3 77545 :=
  .of_fast binary_wf (by decide +kernel)

theorem code207 : Laid false labels text 77545 ConLecheX86.Text.Version37.fn.inst_rev_m.seg4 78478 :=
  .of_fast binary_wf (by decide +kernel)

theorem code208 : Laid false labels text 78478 ConLecheX86.Text.Version37.fn.inst_rev_m.seg5 79398 :=
  .of_fast binary_wf (by decide +kernel)

theorem code209 : Laid false labels text 79398 ConLecheX86.Text.Version37.fn.inst_rev_m.seg6 80264 :=
  .of_fast binary_wf (by decide +kernel)

theorem code210 : Laid false labels text 80264 ConLecheX86.Text.Version37.fn.inst_rev_m.seg7 80601 :=
  .of_fast binary_wf (by decide +kernel)

theorem code211 : Laid false labels text 80601 ConLecheX86.Text.Version37.fn.inst_lr.seg0 81664 :=
  .of_fast binary_wf (by decide +kernel)

theorem code212 : Laid false labels text 81664 ConLecheX86.Text.Version37.fn.inst_lr.seg1 82632 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
