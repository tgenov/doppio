module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code18

The parts from 370 on, before 382, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code370 : Laid false labels text 136488 ConLecheX86.Text.Version37.fn.pr_hoist.seg2 136866 :=
  .of_fast binary_wf (by decide +kernel)

theorem code371 : Laid false labels text 136866 ConLecheX86.Text.Version37.fn.pr_prepare 137390 :=
  .of_fast binary_wf (by decide +kernel)

theorem code372 : Laid false labels text 137390 ConLecheX86.Text.Version37.fn.prepare_major 137593 :=
  .of_fast binary_wf (by decide +kernel)

theorem code373 : Laid false labels text 137593 ConLecheX86.Text.Version37.fn.proof_irrel 137782 :=
  .of_fast binary_wf (by decide +kernel)

theorem code374 : Laid false labels text 137782 ConLecheX86.Text.Version37.fn.prop_irrel 137879 :=
  .of_fast binary_wf (by decide +kernel)

theorem code375 : Laid false labels text 137879 ConLecheX86.Text.Version37.fn.prop_pw.seg0 138648 :=
  .of_fast binary_wf (by decide +kernel)

theorem code376 : Laid false labels text 138648 ConLecheX86.Text.Version37.fn.prop_pw.seg1 139084 :=
  .of_fast binary_wf (by decide +kernel)

theorem code377 : Laid false labels text 139084 ConLecheX86.Text.Version37.fn.ps_plain.seg0 140655 :=
  .of_fast binary_wf (by decide +kernel)

theorem code378 : Laid false labels text 140655 ConLecheX86.Text.Version37.fn.ps_plain.seg1 141736 :=
  .of_fast binary_wf (by decide +kernel)

theorem code379 : Laid false labels text 141736 ConLecheX86.Text.Version37.fn.ps_plain.seg2 142894 :=
  .of_fast binary_wf (by decide +kernel)

theorem code380 : Laid false labels text 142894 ConLecheX86.Text.Version37.fn.ps_plain.seg3 144095 :=
  .of_fast binary_wf (by decide +kernel)

theorem code381 : Laid false labels text 144095 ConLecheX86.Text.Version37.fn.ps_plain.seg4 145301 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
