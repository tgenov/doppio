module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code24

The parts from 474 on, before 487, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code474 : Laid false labels text 186485 ConLecheX86.Text.Version37.fn.wm_run.seg5 187455 :=
  .of_fast binary_wf (by decide +kernel)

theorem code475 : Laid false labels text 187455 ConLecheX86.Text.Version37.fn.wm_run.seg6 188299 :=
  .of_fast binary_wf (by decide +kernel)

theorem code476 : Laid false labels text 188299 ConLecheX86.Text.Version37.fn.wm_run.seg7 188346 :=
  .of_fast binary_wf (by decide +kernel)

theorem code477 : Laid false labels text 188346 ConLecheX86.Text.Version37.fn.wm_iota.seg0 189264 :=
  .of_fast binary_wf (by decide +kernel)

theorem code478 : Laid false labels text 189264 ConLecheX86.Text.Version37.fn.wm_iota.seg1 189350 :=
  .of_fast binary_wf (by decide +kernel)

theorem code479 : Laid false labels text 189350 ConLecheX86.Text.Version37.fn.wscoped 189753 :=
  .of_fast binary_wf (by decide +kernel)

theorem code480 : Laid false labels text 189753 ConLecheX86.Text.Version37.fn.cap_bvar_sweep 189800 :=
  .of_fast binary_wf (by decide +kernel)

theorem code481 : Laid false labels text 189800 ConLecheX86.Text.Version37.fn.cap_flush 189926 :=
  .of_fast binary_wf (by decide +kernel)

theorem code482 : Laid false labels text 189926 ConLecheX86.Text.Version37.fn.cap_promote.seg0 190637 :=
  .of_fast binary_wf (by decide +kernel)

theorem code483 : Laid false labels text 190637 ConLecheX86.Text.Version37.fn.cap_promote.seg1 191515 :=
  .of_fast binary_wf (by decide +kernel)

theorem code484 : Laid false labels text 191515 ConLecheX86.Text.Version37.fn.cap_promote.seg2 191883 :=
  .of_fast binary_wf (by decide +kernel)

theorem code485 : Laid false labels text 191883 ConLecheX86.Text.Version37.fn.cap_rehash.seg0 192875 :=
  .of_fast binary_wf (by decide +kernel)

theorem code486 : Laid false labels text 192875 ConLecheX86.Text.Version37.fn.cap_rehash.seg1 193565 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
