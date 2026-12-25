module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code15

The parts from 292 on, before 327, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code292 : Laid false labels text 112149 ConLecheX86.Text.Version37.fn.nat_mul1add 112226 :=
  .of_fast binary_wf (by decide +kernel)

theorem code293 : Laid false labels text 112226 ConLecheX86.Text.Version37.fn.nat_op_certify 112382 :=
  .of_fast binary_wf (by decide +kernel)

theorem code294 : Laid false labels text 112382 ConLecheX86.Text.Version37.fn.byte_op_certify 112744 :=
  .of_fast binary_wf (by decide +kernel)

theorem code295 : Laid false labels text 112744 ConLecheX86.Text.Version37.fn.nat_op_guard 113129 :=
  .of_fast binary_wf (by decide +kernel)

theorem code296 : Laid false labels text 113129 ConLecheX86.Text.Version37.fn.nat_or 113351 :=
  .of_fast binary_wf (by decide +kernel)

theorem code297 : Laid false labels text 113351 ConLecheX86.Text.Version37.fn.nat_pow_limbs 113578 :=
  .of_fast binary_wf (by decide +kernel)

theorem code298 : Laid false labels text 113578 ConLecheX86.Text.Version37.fn.nat_shape 113653 :=
  .of_fast binary_wf (by decide +kernel)

theorem code299 : Laid false labels text 113653 ConLecheX86.Text.Version37.fn.nat_shl 113850 :=
  .of_fast binary_wf (by decide +kernel)

theorem code300 : Laid false labels text 113850 ConLecheX86.Text.Version37.fn.nat_shr 114162 :=
  .of_fast binary_wf (by decide +kernel)

theorem code301 : Laid false labels text 114162 ConLecheX86.Text.Version37.fn.nat_sqr 114543 :=
  .of_fast binary_wf (by decide +kernel)

theorem code302 : Laid false labels text 114543 ConLecheX86.Text.Version37.fn.nat_sub 114816 :=
  .of_fast binary_wf (by decide +kernel)

theorem code303 : Laid false labels text 114816 ConLecheX86.Text.Version37.fn.nat_succ 115044 :=
  .of_fast binary_wf (by decide +kernel)

theorem code304 : Laid false labels text 115044 ConLecheX86.Text.Version37.fn.nat_view 115089 :=
  .of_fast binary_wf (by decide +kernel)

theorem code305 : Laid false labels text 115089 ConLecheX86.Text.Version37.fn.nat_xor 115329 :=
  .of_fast binary_wf (by decide +kernel)

theorem code306 : Laid false labels text 115329 ConLecheX86.Text.Version37.fn.of_reduce_ax_ok 115538 :=
  .of_fast binary_wf (by decide +kernel)

theorem code307 : Laid false labels text 115538 ConLecheX86.Text.Version37.fn.ovl_pop_to 115655 :=
  .of_fast binary_wf (by decide +kernel)

theorem code308 : Laid false labels text 115655 ConLecheX86.Text.Version37.fn.ovl_push 115905 :=
  .of_fast binary_wf (by decide +kernel)

theorem code309 : Laid false labels text 115905 ConLecheX86.Text.Version37.fn.pa_app 116108 :=
  .of_fast binary_wf (by decide +kernel)

theorem code310 : Laid false labels text 116108 ConLecheX86.Text.Version37.fn.pa_bvar 116209 :=
  .of_fast binary_wf (by decide +kernel)

theorem code311 : Laid false labels text 116209 ConLecheX86.Text.Version37.fn.pa_const 116465 :=
  .of_fast binary_wf (by decide +kernel)

theorem code312 : Laid false labels text 116465 ConLecheX86.Text.Version37.fn.pa_ind 116534 :=
  .of_fast binary_wf (by decide +kernel)

theorem code313 : Laid false labels text 116534 ConLecheX86.Text.Version37.fn.pa_ind_build 117289 :=
  .of_fast binary_wf (by decide +kernel)

theorem code314 : Laid false labels text 117289 ConLecheX86.Text.Version37.fn.pa_ind_res 117891 :=
  .of_fast binary_wf (by decide +kernel)

theorem code315 : Laid false labels text 117891 ConLecheX86.Text.Version37.fn.pa_lam 118094 :=
  .of_fast binary_wf (by decide +kernel)

theorem code316 : Laid false labels text 118094 ConLecheX86.Text.Version37.fn.pa_limax 118297 :=
  .of_fast binary_wf (by decide +kernel)

theorem code317 : Laid false labels text 118297 ConLecheX86.Text.Version37.fn.pa_lmax 118500 :=
  .of_fast binary_wf (by decide +kernel)

theorem code318 : Laid false labels text 118500 ConLecheX86.Text.Version37.fn.pa_lps 118689 :=
  .of_fast binary_wf (by decide +kernel)

theorem code319 : Laid false labels text 118689 ConLecheX86.Text.Version37.fn.pa_lsucc 118841 :=
  .of_fast binary_wf (by decide +kernel)

theorem code320 : Laid false labels text 118841 ConLecheX86.Text.Version37.fn.pa_natval 119039 :=
  .of_fast binary_wf (by decide +kernel)

theorem code321 : Laid false labels text 119039 ConLecheX86.Text.Version37.fn.pa_nnum 119140 :=
  .of_fast binary_wf (by decide +kernel)

theorem code322 : Laid false labels text 119140 ConLecheX86.Text.Version37.fn.pa_nstr 119264 :=
  .of_fast binary_wf (by decide +kernel)

theorem code323 : Laid false labels text 119264 ConLecheX86.Text.Version37.fn.pa_pi 119467 :=
  .of_fast binary_wf (by decide +kernel)

theorem code324 : Laid false labels text 119467 ConLecheX86.Text.Version37.fn.pa_proj 119663 :=
  .of_fast binary_wf (by decide +kernel)

theorem code325 : Laid false labels text 119663 ConLecheX86.Text.Version37.fn.pa_push 119724 :=
  .of_fast binary_wf (by decide +kernel)

theorem code326 : Laid false labels text 119724 ConLecheX86.Text.Version37.fn.pa_rlist 119781 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
