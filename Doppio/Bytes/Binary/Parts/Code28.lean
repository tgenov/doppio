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

theorem code531 : Laid false labels text 221098 ConLecheX86.Text.Version37.fn.ps_lines.seg12 222298 :=
  .of_fast binary_wf (by decide +kernel)

theorem code532 : Laid false labels text 222298 ConLecheX86.Text.Version37.fn.ps_lines.seg13 223479 :=
  .of_fast binary_wf (by decide +kernel)

theorem code533 : Laid false labels text 223479 ConLecheX86.Text.Version37.fn.ps_lines.seg14 224622 :=
  .of_fast binary_wf (by decide +kernel)

theorem code534 : Laid false labels text 224622 ConLecheX86.Text.Version37.fn.ps_lines.seg15 225816 :=
  .of_fast binary_wf (by decide +kernel)

theorem code535 : Laid false labels text 225816 ConLecheX86.Text.Version37.fn.ps_lines.seg16 226914 :=
  .of_fast binary_wf (by decide +kernel)

theorem code536 : Laid false labels text 226914 ConLecheX86.Text.Version37.fn.ps_lines.seg17 227236 :=
  .of_fast binary_wf (by decide +kernel)

theorem code537 : Laid false labels text 227236 ConLecheX86.Text.Version37.fn.msk_off 227310 :=
  .of_fast binary_wf (by decide +kernel)

theorem code538 : Laid false labels text 227310 ConLecheX86.Text.Version37.fn.st_app_far 227446 :=
  .of_fast binary_wf (by decide +kernel)

theorem code539 : Laid false labels text 227446 ConLecheX86.Text.Version37.fn.kr_x2 227707 :=
  .of_fast binary_wf (by decide +kernel)

theorem code540 : Laid false labels text 227707 ConLecheX86.Text.Version37.fn.kr_x_put_w 227962 :=
  .of_fast binary_wf (by decide +kernel)

theorem code541 : Laid false labels text 227962 ConLecheX86.Text.Version37.fn.rule_spare 228201 :=
  .of_fast binary_wf (by decide +kernel)

theorem code542 : Laid false labels text 228201 ConLecheX86.Text.Version37.fn.asks 228954 :=
  .of_fast binary_wf (by decide +kernel)

theorem code543 : Laid false labels text 228954 ConLecheX86.Text.Version37.fn.x2_ends 229176 :=
  .of_fast binary_wf (by decide +kernel)

theorem code544 : Laid false labels text 229176 ConLecheX86.Text.Version37.fn.cl_again_more 229314 :=
  .of_fast binary_wf (by decide +kernel)

theorem code545 : Laid false labels text 229314 ConLecheX86.Text.Version37.fn.defeq_two_types 229515 :=
  .of_fast binary_wf (by decide +kernel)

theorem code546 : Laid false labels text 229515 ConLecheX86.Text.Version37.fn.inst_low 229664 :=
  .of_fast binary_wf (by decide +kernel)

theorem code547 : Laid false labels text 229664 ConLecheX86.Text.Version37.fn.walk_keep.seg0 230701 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
