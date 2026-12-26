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

theorem code213 : Laid false labels text 82632 ConLecheX86.Text.Version37.fn.inst_lr.seg2 83592 :=
  .of_fast binary_wf (by decide +kernel)

theorem code214 : Laid false labels text 83592 ConLecheX86.Text.Version37.fn.inst_lr.seg3 84335 :=
  .of_fast binary_wf (by decide +kernel)

theorem code215 : Laid false labels text 84335 ConLecheX86.Text.Version37.fn.inst_spine 84426 :=
  .of_fast binary_wf (by decide +kernel)

theorem code216 : Laid false labels text 84426 ConLecheX86.Text.Version37.fn.iota_case_at 84520 :=
  .of_fast binary_wf (by decide +kernel)

theorem code217 : Laid false labels text 84520 ConLecheX86.Text.Version37.fn.iota_certs_full 84731 :=
  .of_fast binary_wf (by decide +kernel)

theorem code218 : Laid false labels text 84731 ConLecheX86.Text.Version37.fn.iota_index_ok 84960 :=
  .of_fast binary_wf (by decide +kernel)

theorem code219 : Laid false labels text 84960 ConLecheX86.Text.Version37.fn.iota_rec.seg0 85946 :=
  .of_fast binary_wf (by decide +kernel)

theorem code220 : Laid false labels text 85946 ConLecheX86.Text.Version37.fn.iota_rec.seg1 86410 :=
  .of_fast binary_wf (by decide +kernel)

theorem code221 : Laid false labels text 86410 ConLecheX86.Text.Version37.fn.iota_rec_at 86615 :=
  .of_fast binary_wf (by decide +kernel)

theorem code222 : Laid false labels text 86615 ConLecheX86.Text.Version37.fn.is_prop_type 86691 :=
  .of_fast binary_wf (by decide +kernel)

theorem code223 : Laid false labels text 86691 ConLecheX86.Text.Version37.fn.kr_ctty_get 86697 :=
  .of_fast binary_wf (by decide +kernel)

theorem code224 : Laid false labels text 86697 ConLecheX86.Text.Version37.fn.kr_ctty_put 86746 :=
  .of_fast binary_wf (by decide +kernel)

theorem code225 : Laid false labels text 86746 ConLecheX86.Text.Version37.fn.kr_ctval_get 86752 :=
  .of_fast binary_wf (by decide +kernel)

theorem code226 : Laid false labels text 86752 ConLecheX86.Text.Version37.fn.kr_ctval_put 86801 :=
  .of_fast binary_wf (by decide +kernel)

theorem code227 : Laid false labels text 86801 ConLecheX86.Text.Version37.fn.kr_fresh 86839 :=
  .of_fast binary_wf (by decide +kernel)

theorem code228 : Laid false labels text 86839 ConLecheX86.Text.Version37.fn.kr_type_get 86974 :=
  .of_fast binary_wf (by decide +kernel)

theorem code229 : Laid false labels text 86974 ConLecheX86.Text.Version37.fn.kr_type_put 87215 :=
  .of_fast binary_wf (by decide +kernel)

theorem code230 : Laid false labels text 87215 ConLecheX86.Text.Version37.fn.kr_wcore_get 87359 :=
  .of_fast binary_wf (by decide +kernel)

theorem code231 : Laid false labels text 87359 ConLecheX86.Text.Version37.fn.kr_wcore_put 87561 :=
  .of_fast binary_wf (by decide +kernel)

theorem code232 : Laid false labels text 87561 ConLecheX86.Text.Version37.fn.kr_x_get 87766 :=
  .of_fast binary_wf (by decide +kernel)

theorem code233 : Laid false labels text 87766 ConLecheX86.Text.Version37.fn.kr_x_seen 88240 :=
  .of_fast binary_wf (by decide +kernel)

theorem code234 : Laid false labels text 88240 ConLecheX86.Text.Version37.fn.kr_far 88434 :=
  .of_fast binary_wf (by decide +kernel)

theorem code235 : Laid false labels text 88434 ConLecheX86.Text.Version37.fn.kr_x_put 88777 :=
  .of_fast binary_wf (by decide +kernel)

theorem code236 : Laid false labels text 88777 ConLecheX86.Text.Version37.fn.lazy_delta.seg0 89761 :=
  .of_fast binary_wf (by decide +kernel)

theorem code237 : Laid false labels text 89761 ConLecheX86.Text.Version37.fn.lazy_delta.seg1 90755 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
