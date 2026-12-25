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

theorem code444 : Laid false labels text 171226 ConLecheX86.Text.Version37.fn.st_mk_proj 171661 :=
  .of_fast binary_wf (by decide +kernel)

theorem code445 : Laid false labels text 171661 ConLecheX86.Text.Version37.fn.st_mk_sort 171691 :=
  .of_fast binary_wf (by decide +kernel)

theorem code446 : Laid false labels text 171691 ConLecheX86.Text.Version37.fn.st_mk_strlit 171731 :=
  .of_fast binary_wf (by decide +kernel)

theorem code447 : Laid false labels text 171731 ConLecheX86.Text.Version37.fn.std_axiom_ok 172057 :=
  .of_fast binary_wf (by decide +kernel)

theorem code448 : Laid false labels text 172057 ConLecheX86.Text.Version37.fn.str_lit_to_ctor 172410 :=
  .of_fast binary_wf (by decide +kernel)

theorem code449 : Laid false labels text 172410 ConLecheX86.Text.Version37.fn.str_of_list 172609 :=
  .of_fast binary_wf (by decide +kernel)

theorem code450 : Laid false labels text 172609 ConLecheX86.Text.Version37.fn.struct_eta_cert 172887 :=
  .of_fast binary_wf (by decide +kernel)

theorem code451 : Laid false labels text 172887 ConLecheX86.Text.Version37.fn.struct_eta_expand 173041 :=
  .of_fast binary_wf (by decide +kernel)

theorem code452 : Laid false labels text 173041 ConLecheX86.Text.Version37.fn.struct_eta_full 173644 :=
  .of_fast binary_wf (by decide +kernel)

theorem code453 : Laid false labels text 173644 ConLecheX86.Text.Version37.fn.struct_unit_cert 173840 :=
  .of_fast binary_wf (by decide +kernel)

theorem code454 : Laid false labels text 173840 ConLecheX86.Text.Version37.fn.stuck_irrel 174116 :=
  .of_fast binary_wf (by decide +kernel)

theorem code455 : Laid false labels text 174116 ConLecheX86.Text.Version37.fn.subst_const0 174371 :=
  .of_fast binary_wf (by decide +kernel)

theorem code456 : Laid false labels text 174371 ConLecheX86.Text.Version37.fn.subst_const_all 174995 :=
  .of_fast binary_wf (by decide +kernel)

theorem code457 : Laid false labels text 174995 ConLecheX86.Text.Version37.fn.trust_compiler_ok 175100 :=
  .of_fast binary_wf (by decide +kernel)

theorem code458 : Laid false labels text 175100 ConLecheX86.Text.Version37.fn.unfold_def.seg0 175901 :=
  .of_fast binary_wf (by decide +kernel)

theorem code459 : Laid false labels text 175901 ConLecheX86.Text.Version37.fn.unfold_def.seg1 176750 :=
  .of_fast binary_wf (by decide +kernel)

theorem code460 : Laid false labels text 176750 ConLecheX86.Text.Version37.fn.unfold_def.seg2 177264 :=
  .of_fast binary_wf (by decide +kernel)

theorem code461 : Laid false labels text 177264 ConLecheX86.Text.Version37.fn.unit_like_loop 177845 :=
  .of_fast binary_wf (by decide +kernel)

theorem code462 : Laid false labels text 177845 ConLecheX86.Text.Version37.fn.unres_class 178465 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
