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

theorem code349 : Laid false labels text 128652 ConLecheX86.Text.Version37.fn.pin_list_ok.seg1 128706 :=
  .of_fast binary_wf (by decide +kernel)

theorem code350 : Laid false labels text 128706 ConLecheX86.Text.Version37.fn.pin_matches 128737 :=
  .of_fast binary_wf (by decide +kernel)

theorem code351 : Laid false labels text 128737 ConLecheX86.Text.Version37.fn.pin_term_guard 128787 :=
  .of_fast binary_wf (by decide +kernel)

theorem code352 : Laid false labels text 128787 ConLecheX86.Text.Version37.fn.pm_get 128896 :=
  .of_fast binary_wf (by decide +kernel)

theorem code353 : Laid false labels text 128896 ConLecheX86.Text.Version37.fn.pm_put 129123 :=
  .of_fast binary_wf (by decide +kernel)

theorem code354 : Laid false labels text 129123 ConLecheX86.Text.Version37.fn.pm_far 129458 :=
  .of_fast binary_wf (by decide +kernel)

theorem code355 : Laid false labels text 129458 ConLecheX86.Text.Version37.fn.pm_get_l 129611 :=
  .of_fast binary_wf (by decide +kernel)

theorem code356 : Laid false labels text 129611 ConLecheX86.Text.Version37.fn.pn_blob 130515 :=
  .of_fast binary_wf (by decide +kernel)

theorem code357 : Laid false labels text 130515 ConLecheX86.Text.Version37.fn.pn_dump 131147 :=
  .of_fast binary_wf (by decide +kernel)

theorem code358 : Laid false labels text 131147 ConLecheX86.Text.Version37.fn.pn_entry.seg0 132281 :=
  .of_fast binary_wf (by decide +kernel)

theorem code359 : Laid false labels text 132281 ConLecheX86.Text.Version37.fn.pn_entry.seg1 132826 :=
  .of_fast binary_wf (by decide +kernel)

theorem code360 : Laid false labels text 132826 ConLecheX86.Text.Version37.fn.pn_idname 133000 :=
  .of_fast binary_wf (by decide +kernel)

theorem code361 : Laid false labels text 133000 ConLecheX86.Text.Version37.fn.pn_init 133037 :=
  .of_fast binary_wf (by decide +kernel)

theorem code362 : Laid false labels text 133037 ConLecheX86.Text.Version37.fn.pn_lit 133086 :=
  .of_fast binary_wf (by decide +kernel)

theorem code363 : Laid false labels text 133086 ConLecheX86.Text.Version37.fn.pn_op 133650 :=
  .of_fast binary_wf (by decide +kernel)

theorem code364 : Laid false labels text 133650 ConLecheX86.Text.Version37.fn.pn_ref 133822 :=
  .of_fast binary_wf (by decide +kernel)

theorem code365 : Laid false labels text 133822 ConLecheX86.Text.Version37.fn.pn_sarr 133881 :=
  .of_fast binary_wf (by decide +kernel)

theorem code366 : Laid false labels text 133881 ConLecheX86.Text.Version37.fn.pn_str 133925 :=
  .of_fast binary_wf (by decide +kernel)

theorem code367 : Laid false labels text 133925 ConLecheX86.Text.Version37.fn.pn_variant 134245 :=
  .of_fast binary_wf (by decide +kernel)

theorem code368 : Laid false labels text 134245 ConLecheX86.Text.Version37.fn.pr_hoist.seg0 135332 :=
  .of_fast binary_wf (by decide +kernel)

theorem code369 : Laid false labels text 135332 ConLecheX86.Text.Version37.fn.pr_hoist.seg1 136583 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
