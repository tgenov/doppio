module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code08

The parts from 177 on, before 193, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code177 : Laid false labels text 59358 ConLecheX86.Text.Version37.fn.ib_target_abs 60056 :=
  .of_fast binary_wf (by decide +kernel)

theorem code178 : Laid false labels text 60056 ConLecheX86.Text.Version37.fn.ib_target_class_match 60226 :=
  .of_fast binary_wf (by decide +kernel)

theorem code179 : Laid false labels text 60226 ConLecheX86.Text.Version37.fn.ib_target_k53 61000 :=
  .of_fast binary_wf (by decide +kernel)

theorem code180 : Laid false labels text 61000 ConLecheX86.Text.Version37.fn.ib_target_major_nfs 61172 :=
  .of_fast binary_wf (by decide +kernel)

theorem code181 : Laid false labels text 61172 ConLecheX86.Text.Version37.fn.ib_target_major_of 61823 :=
  .of_fast binary_wf (by decide +kernel)

theorem code182 : Laid false labels text 61823 ConLecheX86.Text.Version37.fn.ib_target_outside_inst 62015 :=
  .of_fast binary_wf (by decide +kernel)

theorem code183 : Laid false labels text 62015 ConLecheX86.Text.Version37.fn.ib_target_params_defeq 62405 :=
  .of_fast binary_wf (by decide +kernel)

theorem code184 : Laid false labels text 62405 ConLecheX86.Text.Version37.fn.ib_target_pi_doms_with 62549 :=
  .of_fast binary_wf (by decide +kernel)

theorem code185 : Laid false labels text 62549 ConLecheX86.Text.Version37.fn.ib_target_pins.seg0 63542 :=
  .of_fast binary_wf (by decide +kernel)

theorem code186 : Laid false labels text 63542 ConLecheX86.Text.Version37.fn.ib_target_pins.seg1 63819 :=
  .of_fast binary_wf (by decide +kernel)

theorem code187 : Laid false labels text 63819 ConLecheX86.Text.Version37.fn.ib_walk_fuel 64307 :=
  .of_fast binary_wf (by decide +kernel)

theorem code188 : Laid false labels text 64307 ConLecheX86.Text.Version37.fn.ib_whnf_tele 64463 :=
  .of_fast binary_wf (by decide +kernel)

theorem code189 : Laid false labels text 64463 ConLecheX86.Text.Version37.fn.ib_with_sort 64559 :=
  .of_fast binary_wf (by decide +kernel)

theorem code190 : Laid false labels text 64559 ConLecheX86.Text.Version37.fn.infer.seg0 65420 :=
  .of_fast binary_wf (by decide +kernel)

theorem code191 : Laid false labels text 65420 ConLecheX86.Text.Version37.fn.infer.seg1 66363 :=
  .of_fast binary_wf (by decide +kernel)

theorem code192 : Laid false labels text 66363 ConLecheX86.Text.Version37.fn.infer.seg2 67274 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
