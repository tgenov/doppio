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

theorem code370 : Laid false labels text 136583 ConLecheX86.Text.Version37.fn.pr_hoist.seg2 136961 :=
  .of_fast binary_wf (by decide +kernel)

theorem code371 : Laid false labels text 136961 ConLecheX86.Text.Version37.fn.pr_prepare 137485 :=
  .of_fast binary_wf (by decide +kernel)

theorem code372 : Laid false labels text 137485 ConLecheX86.Text.Version37.fn.prepare_major 137688 :=
  .of_fast binary_wf (by decide +kernel)

theorem code373 : Laid false labels text 137688 ConLecheX86.Text.Version37.fn.proof_irrel 137877 :=
  .of_fast binary_wf (by decide +kernel)

theorem code374 : Laid false labels text 137877 ConLecheX86.Text.Version37.fn.prop_irrel 137974 :=
  .of_fast binary_wf (by decide +kernel)

theorem code375 : Laid false labels text 137974 ConLecheX86.Text.Version37.fn.prop_pw.seg0 138743 :=
  .of_fast binary_wf (by decide +kernel)

theorem code376 : Laid false labels text 138743 ConLecheX86.Text.Version37.fn.prop_pw.seg1 139179 :=
  .of_fast binary_wf (by decide +kernel)

theorem code377 : Laid false labels text 139179 ConLecheX86.Text.Version37.fn.ps_plain.seg0 140750 :=
  .of_fast binary_wf (by decide +kernel)

theorem code378 : Laid false labels text 140750 ConLecheX86.Text.Version37.fn.ps_plain.seg1 141831 :=
  .of_fast binary_wf (by decide +kernel)

theorem code379 : Laid false labels text 141831 ConLecheX86.Text.Version37.fn.ps_plain.seg2 142989 :=
  .of_fast binary_wf (by decide +kernel)

theorem code380 : Laid false labels text 142989 ConLecheX86.Text.Version37.fn.ps_plain.seg3 144190 :=
  .of_fast binary_wf (by decide +kernel)

theorem code381 : Laid false labels text 144190 ConLecheX86.Text.Version37.fn.ps_plain.seg4 145396 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
