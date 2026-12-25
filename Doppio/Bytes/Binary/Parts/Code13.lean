module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code13

The parts from 254 on, before 272, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code254 : Laid false labels text 98216 ConLecheX86.Text.Version37.fn.byte_lit 98525 :=
  .of_fast binary_wf (by decide +kernel)

theorem code255 : Laid false labels text 98525 ConLecheX86.Text.Version37.fn.lit_shape_ok 98842 :=
  .of_fast binary_wf (by decide +kernel)

theorem code256 : Laid false labels text 98842 ConLecheX86.Text.Version37.fn.lps_eq 98877 :=
  .of_fast binary_wf (by decide +kernel)

theorem code257 : Laid false labels text 98877 ConLecheX86.Text.Version37.fn.lps_has 98904 :=
  .of_fast binary_wf (by decide +kernel)

theorem code258 : Laid false labels text 98904 ConLecheX86.Text.Version37.fn.lps_nodup 98949 :=
  .of_fast binary_wf (by decide +kernel)

theorem code259 : Laid false labels text 98949 ConLecheX86.Text.Version37.fn.lvl_equiv 99139 :=
  .of_fast binary_wf (by decide +kernel)

theorem code260 : Laid false labels text 99139 ConLecheX86.Text.Version37.fn.lvl_equiv_list 99245 :=
  .of_fast binary_wf (by decide +kernel)

theorem code261 : Laid false labels text 99245 ConLecheX86.Text.Version37.fn.lvl_flat 99829 :=
  .of_fast binary_wf (by decide +kernel)

theorem code262 : Laid false labels text 99829 ConLecheX86.Text.Version37.fn.lvl_leq.seg0 100683 :=
  .of_fast binary_wf (by decide +kernel)

theorem code263 : Laid false labels text 100683 ConLecheX86.Text.Version37.fn.lvl_leq.seg1 100877 :=
  .of_fast binary_wf (by decide +kernel)

theorem code264 : Laid false labels text 100877 ConLecheX86.Text.Version37.fn.lvl_leq_split 101283 :=
  .of_fast binary_wf (by decide +kernel)

theorem code265 : Laid false labels text 101283 ConLecheX86.Text.Version37.fn.lvl_nf.seg0 102528 :=
  .of_fast binary_wf (by decide +kernel)

theorem code266 : Laid false labels text 102528 ConLecheX86.Text.Version37.fn.lvl_nf.seg1 103341 :=
  .of_fast binary_wf (by decide +kernel)

theorem code267 : Laid false labels text 103341 ConLecheX86.Text.Version37.fn.lvl_nf.seg2 103610 :=
  .of_fast binary_wf (by decide +kernel)

theorem code268 : Laid false labels text 103610 ConLecheX86.Text.Version37.fn.lvl_simplify 103944 :=
  .of_fast binary_wf (by decide +kernel)

theorem code269 : Laid false labels text 103944 ConLecheX86.Text.Version37.fn.lvl_subst 104237 :=
  .of_fast binary_wf (by decide +kernel)

theorem code270 : Laid false labels text 104237 ConLecheX86.Text.Version37.fn.lvl_subst_m 104570 :=
  .of_fast binary_wf (by decide +kernel)

theorem code271 : Laid false labels text 104570 ConLecheX86.Text.Version37.fn.lvl_zero_where_zero 104913 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
