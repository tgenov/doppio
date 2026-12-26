module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code19

The parts from 382 on, before 391, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code382 : Laid false labels text 145396 ConLecheX86.Text.Version37.fn.ps_plain.seg5 146666 :=
  .of_fast binary_wf (by decide +kernel)

theorem code383 : Laid false labels text 146666 ConLecheX86.Text.Version37.fn.ps_plain.seg6 147851 :=
  .of_fast binary_wf (by decide +kernel)

theorem code384 : Laid false labels text 147851 ConLecheX86.Text.Version37.fn.ps_plain.seg7 148905 :=
  .of_fast binary_wf (by decide +kernel)

theorem code385 : Laid false labels text 148905 ConLecheX86.Text.Version37.fn.ps_plain.seg8 149980 :=
  .of_fast binary_wf (by decide +kernel)

theorem code386 : Laid false labels text 149980 ConLecheX86.Text.Version37.fn.ps_plain.seg9 151132 :=
  .of_fast binary_wf (by decide +kernel)

theorem code387 : Laid false labels text 151132 ConLecheX86.Text.Version37.fn.ps_plain.seg10 152307 :=
  .of_fast binary_wf (by decide +kernel)

theorem code388 : Laid false labels text 152307 ConLecheX86.Text.Version37.fn.ps_plain.seg11 153481 :=
  .of_fast binary_wf (by decide +kernel)

theorem code389 : Laid false labels text 153481 ConLecheX86.Text.Version37.fn.ps_plain.seg12 154654 :=
  .of_fast binary_wf (by decide +kernel)

theorem code390 : Laid false labels text 154654 ConLecheX86.Text.Version37.fn.ps_plain.seg13 155779 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
