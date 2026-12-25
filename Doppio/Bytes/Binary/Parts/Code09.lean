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

theorem code193 : Laid false labels text 67243 ConLecheX86.Text.Version37.fn.infer.seg3 68180 :=
  .of_fast binary_wf (by decide +kernel)

theorem code194 : Laid false labels text 68180 ConLecheX86.Text.Version37.fn.infer.seg4 69201 :=
  .of_fast binary_wf (by decide +kernel)

theorem code195 : Laid false labels text 69201 ConLecheX86.Text.Version37.fn.infer.seg5 70225 :=
  .of_fast binary_wf (by decide +kernel)

theorem code196 : Laid false labels text 70225 ConLecheX86.Text.Version37.fn.infer.seg6 70776 :=
  .of_fast binary_wf (by decide +kernel)

theorem code197 : Laid false labels text 70776 ConLecheX86.Text.Version37.fn.inst_lift.seg0 71614 :=
  .of_fast binary_wf (by decide +kernel)

theorem code198 : Laid false labels text 71614 ConLecheX86.Text.Version37.fn.inst_lift.seg1 72147 :=
  .of_fast binary_wf (by decide +kernel)

theorem code199 : Laid false labels text 72147 ConLecheX86.Text.Version37.fn.inst_list 72152 :=
  .of_fast binary_wf (by decide +kernel)

theorem code200 : Laid false labels text 72152 ConLecheX86.Text.Version37.fn.inst_lparams.seg0 73065 :=
  .of_fast binary_wf (by decide +kernel)

theorem code201 : Laid false labels text 73065 ConLecheX86.Text.Version37.fn.inst_lparams.seg1 73118 :=
  .of_fast binary_wf (by decide +kernel)

theorem code202 : Laid false labels text 73118 ConLecheX86.Text.Version37.fn.inst_rev 73735 :=
  .of_fast binary_wf (by decide +kernel)

theorem code203 : Laid false labels text 73735 ConLecheX86.Text.Version37.fn.inst_rev_m.seg0 74658 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
