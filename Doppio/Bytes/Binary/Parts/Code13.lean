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

theorem code254 : Laid false labels text 98247 ConLecheX86.Text.Version37.fn.byte_lit 98556 :=
  .of_fast binary_wf (by decide +kernel)

theorem code255 : Laid false labels text 98556 ConLecheX86.Text.Version37.fn.lit_shape_ok 98873 :=
  .of_fast binary_wf (by decide +kernel)

theorem code256 : Laid false labels text 98873 ConLecheX86.Text.Version37.fn.lps_eq 98908 :=
  .of_fast binary_wf (by decide +kernel)

theorem code257 : Laid false labels text 98908 ConLecheX86.Text.Version37.fn.lps_has 98935 :=
  .of_fast binary_wf (by decide +kernel)

theorem code258 : Laid false labels text 98935 ConLecheX86.Text.Version37.fn.lps_nodup 98980 :=
  .of_fast binary_wf (by decide +kernel)

theorem code259 : Laid false labels text 98980 ConLecheX86.Text.Version37.fn.lvl_equiv 99170 :=
  .of_fast binary_wf (by decide +kernel)

theorem code260 : Laid false labels text 99170 ConLecheX86.Text.Version37.fn.lvl_equiv_list 99276 :=
  .of_fast binary_wf (by decide +kernel)

theorem code261 : Laid false labels text 99276 ConLecheX86.Text.Version37.fn.lvl_flat 99860 :=
  .of_fast binary_wf (by decide +kernel)

theorem code262 : Laid false labels text 99860 ConLecheX86.Text.Version37.fn.lvl_leq.seg0 100714 :=
  .of_fast binary_wf (by decide +kernel)

theorem code263 : Laid false labels text 100714 ConLecheX86.Text.Version37.fn.lvl_leq.seg1 100908 :=
  .of_fast binary_wf (by decide +kernel)

theorem code264 : Laid false labels text 100908 ConLecheX86.Text.Version37.fn.lvl_leq_split 101314 :=
  .of_fast binary_wf (by decide +kernel)

theorem code265 : Laid false labels text 101314 ConLecheX86.Text.Version37.fn.lvl_nf.seg0 102559 :=
  .of_fast binary_wf (by decide +kernel)

theorem code266 : Laid false labels text 102559 ConLecheX86.Text.Version37.fn.lvl_nf.seg1 103372 :=
  .of_fast binary_wf (by decide +kernel)

theorem code267 : Laid false labels text 103372 ConLecheX86.Text.Version37.fn.lvl_nf.seg2 103641 :=
  .of_fast binary_wf (by decide +kernel)

theorem code268 : Laid false labels text 103641 ConLecheX86.Text.Version37.fn.lvl_simplify 103975 :=
  .of_fast binary_wf (by decide +kernel)

theorem code269 : Laid false labels text 103975 ConLecheX86.Text.Version37.fn.lvl_subst 104268 :=
  .of_fast binary_wf (by decide +kernel)

theorem code270 : Laid false labels text 104268 ConLecheX86.Text.Version37.fn.lvl_subst_m 104601 :=
  .of_fast binary_wf (by decide +kernel)

theorem code271 : Laid false labels text 104601 ConLecheX86.Text.Version37.fn.lvl_zero_where_zero 104944 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
