module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code17

The parts from 349 on, before 370, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code349 : Laid false labels text 128557 ConLecheX86.Text.Version37.fn.pin_list_ok.seg1 128611 :=
  .of_fast binary_wf (by decide +kernel)

theorem code350 : Laid false labels text 128611 ConLecheX86.Text.Version37.fn.pin_matches 128642 :=
  .of_fast binary_wf (by decide +kernel)

theorem code351 : Laid false labels text 128642 ConLecheX86.Text.Version37.fn.pin_term_guard 128692 :=
  .of_fast binary_wf (by decide +kernel)

theorem code352 : Laid false labels text 128692 ConLecheX86.Text.Version37.fn.pm_get 128801 :=
  .of_fast binary_wf (by decide +kernel)

theorem code353 : Laid false labels text 128801 ConLecheX86.Text.Version37.fn.pm_put 129028 :=
  .of_fast binary_wf (by decide +kernel)

theorem code354 : Laid false labels text 129028 ConLecheX86.Text.Version37.fn.pm_far 129363 :=
  .of_fast binary_wf (by decide +kernel)

theorem code355 : Laid false labels text 129363 ConLecheX86.Text.Version37.fn.pm_get_l 129516 :=
  .of_fast binary_wf (by decide +kernel)

theorem code356 : Laid false labels text 129516 ConLecheX86.Text.Version37.fn.pn_blob 130420 :=
  .of_fast binary_wf (by decide +kernel)

theorem code357 : Laid false labels text 130420 ConLecheX86.Text.Version37.fn.pn_dump 131052 :=
  .of_fast binary_wf (by decide +kernel)

theorem code358 : Laid false labels text 131052 ConLecheX86.Text.Version37.fn.pn_entry.seg0 132186 :=
  .of_fast binary_wf (by decide +kernel)

theorem code359 : Laid false labels text 132186 ConLecheX86.Text.Version37.fn.pn_entry.seg1 132731 :=
  .of_fast binary_wf (by decide +kernel)

theorem code360 : Laid false labels text 132731 ConLecheX86.Text.Version37.fn.pn_idname 132905 :=
  .of_fast binary_wf (by decide +kernel)

theorem code361 : Laid false labels text 132905 ConLecheX86.Text.Version37.fn.pn_init 132942 :=
  .of_fast binary_wf (by decide +kernel)

theorem code362 : Laid false labels text 132942 ConLecheX86.Text.Version37.fn.pn_lit 132991 :=
  .of_fast binary_wf (by decide +kernel)

theorem code363 : Laid false labels text 132991 ConLecheX86.Text.Version37.fn.pn_op 133555 :=
  .of_fast binary_wf (by decide +kernel)

theorem code364 : Laid false labels text 133555 ConLecheX86.Text.Version37.fn.pn_ref 133727 :=
  .of_fast binary_wf (by decide +kernel)

theorem code365 : Laid false labels text 133727 ConLecheX86.Text.Version37.fn.pn_sarr 133786 :=
  .of_fast binary_wf (by decide +kernel)

theorem code366 : Laid false labels text 133786 ConLecheX86.Text.Version37.fn.pn_str 133830 :=
  .of_fast binary_wf (by decide +kernel)

theorem code367 : Laid false labels text 133830 ConLecheX86.Text.Version37.fn.pn_variant 134150 :=
  .of_fast binary_wf (by decide +kernel)

theorem code368 : Laid false labels text 134150 ConLecheX86.Text.Version37.fn.pr_hoist.seg0 135237 :=
  .of_fast binary_wf (by decide +kernel)

theorem code369 : Laid false labels text 135237 ConLecheX86.Text.Version37.fn.pr_hoist.seg1 136488 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
