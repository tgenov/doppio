module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code29

The parts from 548 on, before 558, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code548 : Laid false labels text 230550 ConLecheX86.Text.Version37.fn.walk_keep.seg1 230553 :=
  .of_fast binary_wf (by decide +kernel)

theorem code549 : Laid false labels text 230553 ConLecheX86.Text.Version37.fn.walk_deep.seg0 231515 :=
  .of_fast binary_wf (by decide +kernel)

theorem code550 : Laid false labels text 231515 ConLecheX86.Text.Version37.fn.walk_deep.seg1 232510 :=
  .of_fast binary_wf (by decide +kernel)

theorem code551 : Laid false labels text 232510 ConLecheX86.Text.Version37.fn.walk_deep.seg2 233362 :=
  .of_fast binary_wf (by decide +kernel)

theorem code552 : Laid false labels text 233362 ConLecheX86.Text.Version37.fn.inst_rev_q.seg0 234304 :=
  .of_fast binary_wf (by decide +kernel)

theorem code553 : Laid false labels text 234304 ConLecheX86.Text.Version37.fn.inst_rev_q.seg1 234967 :=
  .of_fast binary_wf (by decide +kernel)

theorem code554 : Laid false labels text 234967 ConLecheX86.Text.Version37.fn.close_keep.seg0 235876 :=
  .of_fast binary_wf (by decide +kernel)

theorem code555 : Laid false labels text 235876 ConLecheX86.Text.Version37.fn.close_keep.seg1 236296 :=
  .of_fast binary_wf (by decide +kernel)

theorem code556 : Laid false labels text 236296 ConLecheX86.Text.Version37.fn.walk_was.seg0 237284 :=
  .of_fast binary_wf (by decide +kernel)

theorem code557 : Laid false labels text 237284 ConLecheX86.Text.Version37.fn.walk_was.seg1 238203 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
