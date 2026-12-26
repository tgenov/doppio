module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code22

The parts from 444 on, before 463, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code444 : Laid false labels text 171343 ConLecheX86.Text.Version37.fn.st_mk_proj 171778 :=
  .of_fast binary_wf (by decide +kernel)

theorem code445 : Laid false labels text 171778 ConLecheX86.Text.Version37.fn.st_mk_sort 171808 :=
  .of_fast binary_wf (by decide +kernel)

theorem code446 : Laid false labels text 171808 ConLecheX86.Text.Version37.fn.st_mk_strlit 171848 :=
  .of_fast binary_wf (by decide +kernel)

theorem code447 : Laid false labels text 171848 ConLecheX86.Text.Version37.fn.std_axiom_ok 172174 :=
  .of_fast binary_wf (by decide +kernel)

theorem code448 : Laid false labels text 172174 ConLecheX86.Text.Version37.fn.str_lit_to_ctor 172527 :=
  .of_fast binary_wf (by decide +kernel)

theorem code449 : Laid false labels text 172527 ConLecheX86.Text.Version37.fn.str_of_list 172726 :=
  .of_fast binary_wf (by decide +kernel)

theorem code450 : Laid false labels text 172726 ConLecheX86.Text.Version37.fn.struct_eta_cert 173004 :=
  .of_fast binary_wf (by decide +kernel)

theorem code451 : Laid false labels text 173004 ConLecheX86.Text.Version37.fn.struct_eta_expand 173158 :=
  .of_fast binary_wf (by decide +kernel)

theorem code452 : Laid false labels text 173158 ConLecheX86.Text.Version37.fn.struct_eta_full 173761 :=
  .of_fast binary_wf (by decide +kernel)

theorem code453 : Laid false labels text 173761 ConLecheX86.Text.Version37.fn.struct_unit_cert 173957 :=
  .of_fast binary_wf (by decide +kernel)

theorem code454 : Laid false labels text 173957 ConLecheX86.Text.Version37.fn.stuck_irrel 174233 :=
  .of_fast binary_wf (by decide +kernel)

theorem code455 : Laid false labels text 174233 ConLecheX86.Text.Version37.fn.subst_const0 174488 :=
  .of_fast binary_wf (by decide +kernel)

theorem code456 : Laid false labels text 174488 ConLecheX86.Text.Version37.fn.subst_const_all 175112 :=
  .of_fast binary_wf (by decide +kernel)

theorem code457 : Laid false labels text 175112 ConLecheX86.Text.Version37.fn.trust_compiler_ok 175217 :=
  .of_fast binary_wf (by decide +kernel)

theorem code458 : Laid false labels text 175217 ConLecheX86.Text.Version37.fn.unfold_def.seg0 176018 :=
  .of_fast binary_wf (by decide +kernel)

theorem code459 : Laid false labels text 176018 ConLecheX86.Text.Version37.fn.unfold_def.seg1 176867 :=
  .of_fast binary_wf (by decide +kernel)

theorem code460 : Laid false labels text 176867 ConLecheX86.Text.Version37.fn.unfold_def.seg2 177381 :=
  .of_fast binary_wf (by decide +kernel)

theorem code461 : Laid false labels text 177381 ConLecheX86.Text.Version37.fn.unit_like_loop 177962 :=
  .of_fast binary_wf (by decide +kernel)

theorem code462 : Laid false labels text 177962 ConLecheX86.Text.Version37.fn.unres_class 178582 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
