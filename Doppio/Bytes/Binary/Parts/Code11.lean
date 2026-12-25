module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code11

The parts from 213 on, before 238, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code213 : Laid false labels text 82601 ConLecheX86.Text.Version37.fn.inst_lr.seg2 83561 :=
  .of_fast binary_wf (by decide +kernel)

theorem code214 : Laid false labels text 83561 ConLecheX86.Text.Version37.fn.inst_lr.seg3 84304 :=
  .of_fast binary_wf (by decide +kernel)

theorem code215 : Laid false labels text 84304 ConLecheX86.Text.Version37.fn.inst_spine 84395 :=
  .of_fast binary_wf (by decide +kernel)

theorem code216 : Laid false labels text 84395 ConLecheX86.Text.Version37.fn.iota_case_at 84489 :=
  .of_fast binary_wf (by decide +kernel)

theorem code217 : Laid false labels text 84489 ConLecheX86.Text.Version37.fn.iota_certs_full 84700 :=
  .of_fast binary_wf (by decide +kernel)

theorem code218 : Laid false labels text 84700 ConLecheX86.Text.Version37.fn.iota_index_ok 84929 :=
  .of_fast binary_wf (by decide +kernel)

theorem code219 : Laid false labels text 84929 ConLecheX86.Text.Version37.fn.iota_rec.seg0 85915 :=
  .of_fast binary_wf (by decide +kernel)

theorem code220 : Laid false labels text 85915 ConLecheX86.Text.Version37.fn.iota_rec.seg1 86379 :=
  .of_fast binary_wf (by decide +kernel)

theorem code221 : Laid false labels text 86379 ConLecheX86.Text.Version37.fn.iota_rec_at 86584 :=
  .of_fast binary_wf (by decide +kernel)

theorem code222 : Laid false labels text 86584 ConLecheX86.Text.Version37.fn.is_prop_type 86660 :=
  .of_fast binary_wf (by decide +kernel)

theorem code223 : Laid false labels text 86660 ConLecheX86.Text.Version37.fn.kr_ctty_get 86666 :=
  .of_fast binary_wf (by decide +kernel)

theorem code224 : Laid false labels text 86666 ConLecheX86.Text.Version37.fn.kr_ctty_put 86715 :=
  .of_fast binary_wf (by decide +kernel)

theorem code225 : Laid false labels text 86715 ConLecheX86.Text.Version37.fn.kr_ctval_get 86721 :=
  .of_fast binary_wf (by decide +kernel)

theorem code226 : Laid false labels text 86721 ConLecheX86.Text.Version37.fn.kr_ctval_put 86770 :=
  .of_fast binary_wf (by decide +kernel)

theorem code227 : Laid false labels text 86770 ConLecheX86.Text.Version37.fn.kr_fresh 86808 :=
  .of_fast binary_wf (by decide +kernel)

theorem code228 : Laid false labels text 86808 ConLecheX86.Text.Version37.fn.kr_type_get 86943 :=
  .of_fast binary_wf (by decide +kernel)

theorem code229 : Laid false labels text 86943 ConLecheX86.Text.Version37.fn.kr_type_put 87184 :=
  .of_fast binary_wf (by decide +kernel)

theorem code230 : Laid false labels text 87184 ConLecheX86.Text.Version37.fn.kr_wcore_get 87328 :=
  .of_fast binary_wf (by decide +kernel)

theorem code231 : Laid false labels text 87328 ConLecheX86.Text.Version37.fn.kr_wcore_put 87530 :=
  .of_fast binary_wf (by decide +kernel)

theorem code232 : Laid false labels text 87530 ConLecheX86.Text.Version37.fn.kr_x_get 87735 :=
  .of_fast binary_wf (by decide +kernel)

theorem code233 : Laid false labels text 87735 ConLecheX86.Text.Version37.fn.kr_x_seen 88209 :=
  .of_fast binary_wf (by decide +kernel)

theorem code234 : Laid false labels text 88209 ConLecheX86.Text.Version37.fn.kr_far 88403 :=
  .of_fast binary_wf (by decide +kernel)

theorem code235 : Laid false labels text 88403 ConLecheX86.Text.Version37.fn.kr_x_put 88746 :=
  .of_fast binary_wf (by decide +kernel)

theorem code236 : Laid false labels text 88746 ConLecheX86.Text.Version37.fn.lazy_delta.seg0 89730 :=
  .of_fast binary_wf (by decide +kernel)

theorem code237 : Laid false labels text 89730 ConLecheX86.Text.Version37.fn.lazy_delta.seg1 90724 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
