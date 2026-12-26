module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code12

The parts from 238 on, before 254, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code238 : Laid false labels text 90755 ConLecheX86.Text.Version37.fn.lazy_delta_proj 90930 :=
  .of_fast binary_wf (by decide +kernel)

theorem code239 : Laid false labels text 90930 ConLecheX86.Text.Version37.fn.lazy_delta_step.seg0 91856 :=
  .of_fast binary_wf (by decide +kernel)

theorem code240 : Laid false labels text 91856 ConLecheX86.Text.Version37.fn.lazy_delta_step.seg1 91900 :=
  .of_fast binary_wf (by decide +kernel)

theorem code241 : Laid false labels text 91900 ConLecheX86.Text.Version37.fn.proj_field.seg0 92757 :=
  .of_fast binary_wf (by decide +kernel)

theorem code242 : Laid false labels text 92757 ConLecheX86.Text.Version37.fn.proj_field.seg1 92829 :=
  .of_fast binary_wf (by decide +kernel)

theorem code243 : Laid false labels text 92829 ConLecheX86.Text.Version37.fn.proj_mask.seg0 93760 :=
  .of_fast binary_wf (by decide +kernel)

theorem code244 : Laid false labels text 93760 ConLecheX86.Text.Version37.fn.proj_mask.seg1 94510 :=
  .of_fast binary_wf (by decide +kernel)

theorem code245 : Laid false labels text 94510 ConLecheX86.Text.Version37.fn.leaf_guard.seg0 95521 :=
  .of_fast binary_wf (by decide +kernel)

theorem code246 : Laid false labels text 95521 ConLecheX86.Text.Version37.fn.leaf_guard.seg1 95727 :=
  .of_fast binary_wf (by decide +kernel)

theorem code247 : Laid false labels text 95727 ConLecheX86.Text.Version37.fn.leqv_get 95788 :=
  .of_fast binary_wf (by decide +kernel)

theorem code248 : Laid false labels text 95788 ConLecheX86.Text.Version37.fn.leqv_put 95851 :=
  .of_fast binary_wf (by decide +kernel)

theorem code249 : Laid false labels text 95851 ConLecheX86.Text.Version37.fn.lift_loose.seg0 96686 :=
  .of_fast binary_wf (by decide +kernel)

theorem code250 : Laid false labels text 96686 ConLecheX86.Text.Version37.fn.lift_loose.seg1 96804 :=
  .of_fast binary_wf (by decide +kernel)

theorem code251 : Laid false labels text 96804 ConLecheX86.Text.Version37.fn.lit_major_to_ctor 97207 :=
  .of_fast binary_wf (by decide +kernel)

theorem code252 : Laid false labels text 97207 ConLecheX86.Text.Version37.fn.lit_ok 97558 :=
  .of_fast binary_wf (by decide +kernel)

theorem code253 : Laid false labels text 97558 ConLecheX86.Text.Version37.fn.byte_env 98247 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
