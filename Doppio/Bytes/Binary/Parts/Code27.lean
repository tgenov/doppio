module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code27

The parts from 522 on, before 531, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code522 : Laid false labels text 210421 ConLecheX86.Text.Version37.fn.ps_lines.seg3 211651 :=
  .of_fast binary_wf (by decide +kernel)

theorem code523 : Laid false labels text 211651 ConLecheX86.Text.Version37.fn.ps_lines.seg4 212875 :=
  .of_fast binary_wf (by decide +kernel)

theorem code524 : Laid false labels text 212875 ConLecheX86.Text.Version37.fn.ps_lines.seg5 214135 :=
  .of_fast binary_wf (by decide +kernel)

theorem code525 : Laid false labels text 214135 ConLecheX86.Text.Version37.fn.ps_lines.seg6 215376 :=
  .of_fast binary_wf (by decide +kernel)

theorem code526 : Laid false labels text 215376 ConLecheX86.Text.Version37.fn.ps_lines.seg7 216476 :=
  .of_fast binary_wf (by decide +kernel)

theorem code527 : Laid false labels text 216476 ConLecheX86.Text.Version37.fn.ps_lines.seg8 217541 :=
  .of_fast binary_wf (by decide +kernel)

theorem code528 : Laid false labels text 217541 ConLecheX86.Text.Version37.fn.ps_lines.seg9 218722 :=
  .of_fast binary_wf (by decide +kernel)

theorem code529 : Laid false labels text 218722 ConLecheX86.Text.Version37.fn.ps_lines.seg10 219868 :=
  .of_fast binary_wf (by decide +kernel)

theorem code530 : Laid false labels text 219868 ConLecheX86.Text.Version37.fn.ps_lines.seg11 221098 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
