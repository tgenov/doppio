module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code31

The parts from 567 on, before 580, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code567 : Laid false labels text 245587 ConLecheX86.Text.Version37.fn.walks_b.seg3 246429 :=
  .of_fast binary_wf (by decide +kernel)

theorem code568 : Laid false labels text 246429 ConLecheX86.Text.Version37.fn.walks_b.seg4 247278 :=
  .of_fast binary_wf (by decide +kernel)

theorem code569 : Laid false labels text 247278 ConLecheX86.Text.Version37.fn.walks_b.seg5 248158 :=
  .of_fast binary_wf (by decide +kernel)

theorem code570 : Laid false labels text 248158 ConLecheX86.Text.Version37.fn.walks_b.seg6 248950 :=
  .of_fast binary_wf (by decide +kernel)

theorem code571 : Laid false labels text 248950 ConLecheX86.Text.Version37.fn.walks_b.seg7 249007 :=
  .of_fast binary_wf (by decide +kernel)

theorem code572 : Laid false labels text 249007 ConLecheX86.Text.Version37.fn.lift_keep.seg0 249882 :=
  .of_fast binary_wf (by decide +kernel)

theorem code573 : Laid false labels text 249882 ConLecheX86.Text.Version37.fn.lift_keep.seg1 250166 :=
  .of_fast binary_wf (by decide +kernel)

theorem code574 : Laid false labels text 250166 ConLecheX86.Text.Version37.fn.ps_lines_more.seg0 251340 :=
  .of_fast binary_wf (by decide +kernel)

theorem code575 : Laid false labels text 251340 ConLecheX86.Text.Version37.fn.ps_lines_more.seg1 251531 :=
  .of_fast binary_wf (by decide +kernel)

theorem code576 : Laid false labels text 251531 ConLecheX86.Text.Version37.fn.dq_last 251844 :=
  .of_fast binary_wf (by decide +kernel)

theorem code577 : Laid false labels text 251844 ConLecheX86.Text.Version37.fn.unres_walk 252471 :=
  .of_fast binary_wf (by decide +kernel)

theorem code578 : Laid false labels text 252471 ConLecheX86.Text.Version37.fn.walk_back 252747 :=
  .of_fast binary_wf (by decide +kernel)

theorem code579 : Laid false labels text 252747 ConLecheX86.Text.Version37.fn.walk_back2 252941 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
