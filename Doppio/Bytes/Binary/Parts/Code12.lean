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

theorem code238 : Laid false labels text 90724 ConLecheX86.Text.Version37.fn.lazy_delta_proj 90899 :=
  .of_fast binary_wf (by decide +kernel)

theorem code239 : Laid false labels text 90899 ConLecheX86.Text.Version37.fn.lazy_delta_step.seg0 91825 :=
  .of_fast binary_wf (by decide +kernel)

theorem code240 : Laid false labels text 91825 ConLecheX86.Text.Version37.fn.lazy_delta_step.seg1 91869 :=
  .of_fast binary_wf (by decide +kernel)

theorem code241 : Laid false labels text 91869 ConLecheX86.Text.Version37.fn.proj_field.seg0 92726 :=
  .of_fast binary_wf (by decide +kernel)

theorem code242 : Laid false labels text 92726 ConLecheX86.Text.Version37.fn.proj_field.seg1 92798 :=
  .of_fast binary_wf (by decide +kernel)

theorem code243 : Laid false labels text 92798 ConLecheX86.Text.Version37.fn.proj_mask.seg0 93729 :=
  .of_fast binary_wf (by decide +kernel)

theorem code244 : Laid false labels text 93729 ConLecheX86.Text.Version37.fn.proj_mask.seg1 94479 :=
  .of_fast binary_wf (by decide +kernel)

theorem code245 : Laid false labels text 94479 ConLecheX86.Text.Version37.fn.leaf_guard.seg0 95490 :=
  .of_fast binary_wf (by decide +kernel)

theorem code246 : Laid false labels text 95490 ConLecheX86.Text.Version37.fn.leaf_guard.seg1 95696 :=
  .of_fast binary_wf (by decide +kernel)

theorem code247 : Laid false labels text 95696 ConLecheX86.Text.Version37.fn.leqv_get 95757 :=
  .of_fast binary_wf (by decide +kernel)

theorem code248 : Laid false labels text 95757 ConLecheX86.Text.Version37.fn.leqv_put 95820 :=
  .of_fast binary_wf (by decide +kernel)

theorem code249 : Laid false labels text 95820 ConLecheX86.Text.Version37.fn.lift_loose.seg0 96655 :=
  .of_fast binary_wf (by decide +kernel)

theorem code250 : Laid false labels text 96655 ConLecheX86.Text.Version37.fn.lift_loose.seg1 96773 :=
  .of_fast binary_wf (by decide +kernel)

theorem code251 : Laid false labels text 96773 ConLecheX86.Text.Version37.fn.lit_major_to_ctor 97176 :=
  .of_fast binary_wf (by decide +kernel)

theorem code252 : Laid false labels text 97176 ConLecheX86.Text.Version37.fn.lit_ok 97527 :=
  .of_fast binary_wf (by decide +kernel)

theorem code253 : Laid false labels text 97527 ConLecheX86.Text.Version37.fn.byte_env 98216 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
