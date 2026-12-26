module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code09

The parts from 193 on, before 204, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code193 : Laid false labels text 67274 ConLecheX86.Text.Version37.fn.infer.seg3 68211 :=
  .of_fast binary_wf (by decide +kernel)

theorem code194 : Laid false labels text 68211 ConLecheX86.Text.Version37.fn.infer.seg4 69232 :=
  .of_fast binary_wf (by decide +kernel)

theorem code195 : Laid false labels text 69232 ConLecheX86.Text.Version37.fn.infer.seg5 70256 :=
  .of_fast binary_wf (by decide +kernel)

theorem code196 : Laid false labels text 70256 ConLecheX86.Text.Version37.fn.infer.seg6 70807 :=
  .of_fast binary_wf (by decide +kernel)

theorem code197 : Laid false labels text 70807 ConLecheX86.Text.Version37.fn.inst_lift.seg0 71645 :=
  .of_fast binary_wf (by decide +kernel)

theorem code198 : Laid false labels text 71645 ConLecheX86.Text.Version37.fn.inst_lift.seg1 72178 :=
  .of_fast binary_wf (by decide +kernel)

theorem code199 : Laid false labels text 72178 ConLecheX86.Text.Version37.fn.inst_list 72183 :=
  .of_fast binary_wf (by decide +kernel)

theorem code200 : Laid false labels text 72183 ConLecheX86.Text.Version37.fn.inst_lparams.seg0 73096 :=
  .of_fast binary_wf (by decide +kernel)

theorem code201 : Laid false labels text 73096 ConLecheX86.Text.Version37.fn.inst_lparams.seg1 73149 :=
  .of_fast binary_wf (by decide +kernel)

theorem code202 : Laid false labels text 73149 ConLecheX86.Text.Version37.fn.inst_rev 73766 :=
  .of_fast binary_wf (by decide +kernel)

theorem code203 : Laid false labels text 73766 ConLecheX86.Text.Version37.fn.inst_rev_m.seg0 74689 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
