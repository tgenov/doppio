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

theorem code272 : Laid false labels text 104913 ConLecheX86.Text.Version37.fn.lvl_zeroness 105075 :=
  .of_fast binary_wf (by decide +kernel)

theorem code273 : Laid false labels text 105075 ConLecheX86.Text.Version37.fn.major_is_proof 105213 :=
  .of_fast binary_wf (by decide +kernel)

theorem code274 : Laid false labels text 105213 ConLecheX86.Text.Version37.fn.major_to_ctor 106104 :=
  .of_fast binary_wf (by decide +kernel)

theorem code275 : Laid false labels text 106104 ConLecheX86.Text.Version37.fn.mk_app_n 106191 :=
  .of_fast binary_wf (by decide +kernel)

theorem code276 : Laid false labels text 106191 ConLecheX86.Text.Version37.fn.moved 106884 :=
  .of_fast binary_wf (by decide +kernel)

theorem code277 : Laid false labels text 106884 ConLecheX86.Text.Version37.fn.names_consts 107674 :=
  .of_fast binary_wf (by decide +kernel)

theorem code278 : Laid false labels text 107674 ConLecheX86.Text.Version37.fn.names_pass 107791 :=
  .of_fast binary_wf (by decide +kernel)

theorem code279 : Laid false labels text 107791 ConLecheX86.Text.Version37.fn.names_first 108099 :=
  .of_fast binary_wf (by decide +kernel)

theorem code280 : Laid false labels text 108099 ConLecheX86.Text.Version37.fn.check_constant_val 108432 :=
  .of_fast binary_wf (by decide +kernel)

theorem code281 : Laid false labels text 108432 ConLecheX86.Text.Version37.fn.pa_lparam 108730 :=
  .of_fast binary_wf (by decide +kernel)

theorem code282 : Laid false labels text 108730 ConLecheX86.Text.Version37.fn.nat_and 108874 :=
  .of_fast binary_wf (by decide +kernel)

theorem code283 : Laid false labels text 108874 ConLecheX86.Text.Version37.fn.nat_big.seg0 109748 :=
  .of_fast binary_wf (by decide +kernel)

theorem code284 : Laid false labels text 109748 ConLecheX86.Text.Version37.fn.nat_big.seg1 109811 :=
  .of_fast binary_wf (by decide +kernel)

theorem code285 : Laid false labels text 109811 ConLecheX86.Text.Version37.fn.nat_binop 110390 :=
  .of_fast binary_wf (by decide +kernel)

theorem code286 : Laid false labels text 110390 ConLecheX86.Text.Version37.fn.nat_cmp 110434 :=
  .of_fast binary_wf (by decide +kernel)

theorem code287 : Laid false labels text 110434 ConLecheX86.Text.Version37.fn.nat_divmod 111026 :=
  .of_fast binary_wf (by decide +kernel)

theorem code288 : Laid false labels text 111026 ConLecheX86.Text.Version37.fn.nat_from_dec 111263 :=
  .of_fast binary_wf (by decide +kernel)

theorem code289 : Laid false labels text 111263 ConLecheX86.Text.Version37.fn.nat_gcd_limbs 111461 :=
  .of_fast binary_wf (by decide +kernel)

theorem code290 : Laid false labels text 111461 ConLecheX86.Text.Version37.fn.nat_make 111511 :=
  .of_fast binary_wf (by decide +kernel)

theorem code291 : Laid false labels text 111511 ConLecheX86.Text.Version37.fn.nat_mul 112149 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
