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

theorem code567 : Laid false labels text 245436 ConLecheX86.Text.Version37.fn.walks_b.seg3 246278 :=
  .of_fast binary_wf (by decide +kernel)

theorem code568 : Laid false labels text 246278 ConLecheX86.Text.Version37.fn.walks_b.seg4 247127 :=
  .of_fast binary_wf (by decide +kernel)

theorem code569 : Laid false labels text 247127 ConLecheX86.Text.Version37.fn.walks_b.seg5 248007 :=
  .of_fast binary_wf (by decide +kernel)

theorem code570 : Laid false labels text 248007 ConLecheX86.Text.Version37.fn.walks_b.seg6 248799 :=
  .of_fast binary_wf (by decide +kernel)

theorem code571 : Laid false labels text 248799 ConLecheX86.Text.Version37.fn.walks_b.seg7 248856 :=
  .of_fast binary_wf (by decide +kernel)

theorem code572 : Laid false labels text 248856 ConLecheX86.Text.Version37.fn.lift_keep.seg0 249731 :=
  .of_fast binary_wf (by decide +kernel)

theorem code573 : Laid false labels text 249731 ConLecheX86.Text.Version37.fn.lift_keep.seg1 250015 :=
  .of_fast binary_wf (by decide +kernel)

theorem code574 : Laid false labels text 250015 ConLecheX86.Text.Version37.fn.ps_lines_more.seg0 251189 :=
  .of_fast binary_wf (by decide +kernel)

theorem code575 : Laid false labels text 251189 ConLecheX86.Text.Version37.fn.ps_lines_more.seg1 251380 :=
  .of_fast binary_wf (by decide +kernel)

theorem code576 : Laid false labels text 251380 ConLecheX86.Text.Version37.fn.dq_last 251693 :=
  .of_fast binary_wf (by decide +kernel)

theorem code577 : Laid false labels text 251693 ConLecheX86.Text.Version37.fn.unres_walk 252320 :=
  .of_fast binary_wf (by decide +kernel)

theorem code578 : Laid false labels text 252320 ConLecheX86.Text.Version37.fn.walk_back 252596 :=
  .of_fast binary_wf (by decide +kernel)

theorem code579 : Laid false labels text 252596 ConLecheX86.Text.Version37.fn.walk_back2 252790 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
