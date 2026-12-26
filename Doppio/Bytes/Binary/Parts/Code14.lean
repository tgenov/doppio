module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code14

The parts from 272 on, before 292, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code272 : Laid false labels text 104944 ConLecheX86.Text.Version37.fn.lvl_zeroness 105106 :=
  .of_fast binary_wf (by decide +kernel)

theorem code273 : Laid false labels text 105106 ConLecheX86.Text.Version37.fn.major_is_proof 105244 :=
  .of_fast binary_wf (by decide +kernel)

theorem code274 : Laid false labels text 105244 ConLecheX86.Text.Version37.fn.major_to_ctor 106135 :=
  .of_fast binary_wf (by decide +kernel)

theorem code275 : Laid false labels text 106135 ConLecheX86.Text.Version37.fn.mk_app_n 106222 :=
  .of_fast binary_wf (by decide +kernel)

theorem code276 : Laid false labels text 106222 ConLecheX86.Text.Version37.fn.moved 106915 :=
  .of_fast binary_wf (by decide +kernel)

theorem code277 : Laid false labels text 106915 ConLecheX86.Text.Version37.fn.names_consts 107705 :=
  .of_fast binary_wf (by decide +kernel)

theorem code278 : Laid false labels text 107705 ConLecheX86.Text.Version37.fn.names_pass 107822 :=
  .of_fast binary_wf (by decide +kernel)

theorem code279 : Laid false labels text 107822 ConLecheX86.Text.Version37.fn.names_first 108130 :=
  .of_fast binary_wf (by decide +kernel)

theorem code280 : Laid false labels text 108130 ConLecheX86.Text.Version37.fn.check_constant_val 108463 :=
  .of_fast binary_wf (by decide +kernel)

theorem code281 : Laid false labels text 108463 ConLecheX86.Text.Version37.fn.pa_lparam 108761 :=
  .of_fast binary_wf (by decide +kernel)

theorem code282 : Laid false labels text 108761 ConLecheX86.Text.Version37.fn.nat_and 108905 :=
  .of_fast binary_wf (by decide +kernel)

theorem code283 : Laid false labels text 108905 ConLecheX86.Text.Version37.fn.nat_big.seg0 109779 :=
  .of_fast binary_wf (by decide +kernel)

theorem code284 : Laid false labels text 109779 ConLecheX86.Text.Version37.fn.nat_big.seg1 109842 :=
  .of_fast binary_wf (by decide +kernel)

theorem code285 : Laid false labels text 109842 ConLecheX86.Text.Version37.fn.nat_binop 110421 :=
  .of_fast binary_wf (by decide +kernel)

theorem code286 : Laid false labels text 110421 ConLecheX86.Text.Version37.fn.nat_cmp 110465 :=
  .of_fast binary_wf (by decide +kernel)

theorem code287 : Laid false labels text 110465 ConLecheX86.Text.Version37.fn.nat_divmod 111057 :=
  .of_fast binary_wf (by decide +kernel)

theorem code288 : Laid false labels text 111057 ConLecheX86.Text.Version37.fn.nat_from_dec 111294 :=
  .of_fast binary_wf (by decide +kernel)

theorem code289 : Laid false labels text 111294 ConLecheX86.Text.Version37.fn.nat_gcd_limbs 111492 :=
  .of_fast binary_wf (by decide +kernel)

theorem code290 : Laid false labels text 111492 ConLecheX86.Text.Version37.fn.nat_make 111542 :=
  .of_fast binary_wf (by decide +kernel)

theorem code291 : Laid false labels text 111542 ConLecheX86.Text.Version37.fn.nat_mul 112180 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
