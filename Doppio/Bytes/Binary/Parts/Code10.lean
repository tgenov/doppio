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

theorem code204 : Laid false labels text 74658 ConLecheX86.Text.Version37.fn.inst_rev_m.seg1 75678 :=
  .of_fast binary_wf (by decide +kernel)

theorem code205 : Laid false labels text 75678 ConLecheX86.Text.Version37.fn.inst_rev_m.seg2 76583 :=
  .of_fast binary_wf (by decide +kernel)

theorem code206 : Laid false labels text 76583 ConLecheX86.Text.Version37.fn.inst_rev_m.seg3 77514 :=
  .of_fast binary_wf (by decide +kernel)

theorem code207 : Laid false labels text 77514 ConLecheX86.Text.Version37.fn.inst_rev_m.seg4 78447 :=
  .of_fast binary_wf (by decide +kernel)

theorem code208 : Laid false labels text 78447 ConLecheX86.Text.Version37.fn.inst_rev_m.seg5 79367 :=
  .of_fast binary_wf (by decide +kernel)

theorem code209 : Laid false labels text 79367 ConLecheX86.Text.Version37.fn.inst_rev_m.seg6 80233 :=
  .of_fast binary_wf (by decide +kernel)

theorem code210 : Laid false labels text 80233 ConLecheX86.Text.Version37.fn.inst_rev_m.seg7 80570 :=
  .of_fast binary_wf (by decide +kernel)

theorem code211 : Laid false labels text 80570 ConLecheX86.Text.Version37.fn.inst_lr.seg0 81633 :=
  .of_fast binary_wf (by decide +kernel)

theorem code212 : Laid false labels text 81633 ConLecheX86.Text.Version37.fn.inst_lr.seg1 82601 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
