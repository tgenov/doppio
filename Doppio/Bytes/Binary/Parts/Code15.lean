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

theorem code292 : Laid false labels text 112180 ConLecheX86.Text.Version37.fn.nat_mul1add 112257 :=
  .of_fast binary_wf (by decide +kernel)

theorem code293 : Laid false labels text 112257 ConLecheX86.Text.Version37.fn.nat_op_certify 112445 :=
  .of_fast binary_wf (by decide +kernel)

theorem code294 : Laid false labels text 112445 ConLecheX86.Text.Version37.fn.byte_op_certify 112807 :=
  .of_fast binary_wf (by decide +kernel)

theorem code295 : Laid false labels text 112807 ConLecheX86.Text.Version37.fn.nat_op_guard 113224 :=
  .of_fast binary_wf (by decide +kernel)

theorem code296 : Laid false labels text 113224 ConLecheX86.Text.Version37.fn.nat_or 113446 :=
  .of_fast binary_wf (by decide +kernel)

theorem code297 : Laid false labels text 113446 ConLecheX86.Text.Version37.fn.nat_pow_limbs 113673 :=
  .of_fast binary_wf (by decide +kernel)

theorem code298 : Laid false labels text 113673 ConLecheX86.Text.Version37.fn.nat_shape 113748 :=
  .of_fast binary_wf (by decide +kernel)

theorem code299 : Laid false labels text 113748 ConLecheX86.Text.Version37.fn.nat_shl 113945 :=
  .of_fast binary_wf (by decide +kernel)

theorem code300 : Laid false labels text 113945 ConLecheX86.Text.Version37.fn.nat_shr 114257 :=
  .of_fast binary_wf (by decide +kernel)

theorem code301 : Laid false labels text 114257 ConLecheX86.Text.Version37.fn.nat_sqr 114638 :=
  .of_fast binary_wf (by decide +kernel)

theorem code302 : Laid false labels text 114638 ConLecheX86.Text.Version37.fn.nat_sub 114911 :=
  .of_fast binary_wf (by decide +kernel)

theorem code303 : Laid false labels text 114911 ConLecheX86.Text.Version37.fn.nat_succ 115139 :=
  .of_fast binary_wf (by decide +kernel)

theorem code304 : Laid false labels text 115139 ConLecheX86.Text.Version37.fn.nat_view 115184 :=
  .of_fast binary_wf (by decide +kernel)

theorem code305 : Laid false labels text 115184 ConLecheX86.Text.Version37.fn.nat_xor 115424 :=
  .of_fast binary_wf (by decide +kernel)

theorem code306 : Laid false labels text 115424 ConLecheX86.Text.Version37.fn.of_reduce_ax_ok 115633 :=
  .of_fast binary_wf (by decide +kernel)

theorem code307 : Laid false labels text 115633 ConLecheX86.Text.Version37.fn.ovl_pop_to 115750 :=
  .of_fast binary_wf (by decide +kernel)

theorem code308 : Laid false labels text 115750 ConLecheX86.Text.Version37.fn.ovl_push 116000 :=
  .of_fast binary_wf (by decide +kernel)

theorem code309 : Laid false labels text 116000 ConLecheX86.Text.Version37.fn.pa_app 116203 :=
  .of_fast binary_wf (by decide +kernel)

theorem code310 : Laid false labels text 116203 ConLecheX86.Text.Version37.fn.pa_bvar 116304 :=
  .of_fast binary_wf (by decide +kernel)

theorem code311 : Laid false labels text 116304 ConLecheX86.Text.Version37.fn.pa_const 116560 :=
  .of_fast binary_wf (by decide +kernel)

theorem code312 : Laid false labels text 116560 ConLecheX86.Text.Version37.fn.pa_ind 116629 :=
  .of_fast binary_wf (by decide +kernel)

theorem code313 : Laid false labels text 116629 ConLecheX86.Text.Version37.fn.pa_ind_build 117384 :=
  .of_fast binary_wf (by decide +kernel)

theorem code314 : Laid false labels text 117384 ConLecheX86.Text.Version37.fn.pa_ind_res 117986 :=
  .of_fast binary_wf (by decide +kernel)

theorem code315 : Laid false labels text 117986 ConLecheX86.Text.Version37.fn.pa_lam 118189 :=
  .of_fast binary_wf (by decide +kernel)

theorem code316 : Laid false labels text 118189 ConLecheX86.Text.Version37.fn.pa_limax 118392 :=
  .of_fast binary_wf (by decide +kernel)

theorem code317 : Laid false labels text 118392 ConLecheX86.Text.Version37.fn.pa_lmax 118595 :=
  .of_fast binary_wf (by decide +kernel)

theorem code318 : Laid false labels text 118595 ConLecheX86.Text.Version37.fn.pa_lps 118784 :=
  .of_fast binary_wf (by decide +kernel)

theorem code319 : Laid false labels text 118784 ConLecheX86.Text.Version37.fn.pa_lsucc 118936 :=
  .of_fast binary_wf (by decide +kernel)

theorem code320 : Laid false labels text 118936 ConLecheX86.Text.Version37.fn.pa_natval 119134 :=
  .of_fast binary_wf (by decide +kernel)

theorem code321 : Laid false labels text 119134 ConLecheX86.Text.Version37.fn.pa_nnum 119235 :=
  .of_fast binary_wf (by decide +kernel)

theorem code322 : Laid false labels text 119235 ConLecheX86.Text.Version37.fn.pa_nstr 119359 :=
  .of_fast binary_wf (by decide +kernel)

theorem code323 : Laid false labels text 119359 ConLecheX86.Text.Version37.fn.pa_pi 119562 :=
  .of_fast binary_wf (by decide +kernel)

theorem code324 : Laid false labels text 119562 ConLecheX86.Text.Version37.fn.pa_proj 119758 :=
  .of_fast binary_wf (by decide +kernel)

theorem code325 : Laid false labels text 119758 ConLecheX86.Text.Version37.fn.pa_push 119819 :=
  .of_fast binary_wf (by decide +kernel)

theorem code326 : Laid false labels text 119819 ConLecheX86.Text.Version37.fn.pa_rlist 119876 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
