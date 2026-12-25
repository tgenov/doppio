module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code28

The parts from 531 on, before 548, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code531 : Laid false labels text 220947 ConLecheX86.Text.Version37.fn.ps_lines.seg12 222147 :=
  .of_fast binary_wf (by decide +kernel)

theorem code532 : Laid false labels text 222147 ConLecheX86.Text.Version37.fn.ps_lines.seg13 223328 :=
  .of_fast binary_wf (by decide +kernel)

theorem code533 : Laid false labels text 223328 ConLecheX86.Text.Version37.fn.ps_lines.seg14 224471 :=
  .of_fast binary_wf (by decide +kernel)

theorem code534 : Laid false labels text 224471 ConLecheX86.Text.Version37.fn.ps_lines.seg15 225665 :=
  .of_fast binary_wf (by decide +kernel)

theorem code535 : Laid false labels text 225665 ConLecheX86.Text.Version37.fn.ps_lines.seg16 226763 :=
  .of_fast binary_wf (by decide +kernel)

theorem code536 : Laid false labels text 226763 ConLecheX86.Text.Version37.fn.ps_lines.seg17 227085 :=
  .of_fast binary_wf (by decide +kernel)

theorem code537 : Laid false labels text 227085 ConLecheX86.Text.Version37.fn.msk_off 227159 :=
  .of_fast binary_wf (by decide +kernel)

theorem code538 : Laid false labels text 227159 ConLecheX86.Text.Version37.fn.st_app_far 227295 :=
  .of_fast binary_wf (by decide +kernel)

theorem code539 : Laid false labels text 227295 ConLecheX86.Text.Version37.fn.kr_x2 227556 :=
  .of_fast binary_wf (by decide +kernel)

theorem code540 : Laid false labels text 227556 ConLecheX86.Text.Version37.fn.kr_x_put_w 227811 :=
  .of_fast binary_wf (by decide +kernel)

theorem code541 : Laid false labels text 227811 ConLecheX86.Text.Version37.fn.rule_spare 228050 :=
  .of_fast binary_wf (by decide +kernel)

theorem code542 : Laid false labels text 228050 ConLecheX86.Text.Version37.fn.asks 228803 :=
  .of_fast binary_wf (by decide +kernel)

theorem code543 : Laid false labels text 228803 ConLecheX86.Text.Version37.fn.x2_ends 229025 :=
  .of_fast binary_wf (by decide +kernel)

theorem code544 : Laid false labels text 229025 ConLecheX86.Text.Version37.fn.cl_again_more 229163 :=
  .of_fast binary_wf (by decide +kernel)

theorem code545 : Laid false labels text 229163 ConLecheX86.Text.Version37.fn.defeq_two_types 229364 :=
  .of_fast binary_wf (by decide +kernel)

theorem code546 : Laid false labels text 229364 ConLecheX86.Text.Version37.fn.inst_low 229513 :=
  .of_fast binary_wf (by decide +kernel)

theorem code547 : Laid false labels text 229513 ConLecheX86.Text.Version37.fn.walk_keep.seg0 230550 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
