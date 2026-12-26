module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code06

The parts from 131 on, before 150, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code131 : Laid false labels text 45542 ConLecheX86.Text.Version37.fn.ib_member_flags_check 45723 :=
  .of_fast binary_wf (by decide +kernel)

theorem code132 : Laid false labels text 45723 ConLecheX86.Text.Version37.fn.ib_mentions_any 46297 :=
  .of_fast binary_wf (by decide +kernel)

theorem code133 : Laid false labels text 46297 ConLecheX86.Text.Version37.fn.ib_minors_from 46451 :=
  .of_fast binary_wf (by decide +kernel)

theorem code134 : Laid false labels text 46451 ConLecheX86.Text.Version37.fn.ib_name_nodup 46514 :=
  .of_fast binary_wf (by decide +kernel)

theorem code135 : Laid false labels text 46514 ConLecheX86.Text.Version37.fn.ib_nest_container 46814 :=
  .of_fast binary_wf (by decide +kernel)

theorem code136 : Laid false labels text 46814 ConLecheX86.Text.Version37.fn.ib_nest_crest 47010 :=
  .of_fast binary_wf (by decide +kernel)

theorem code137 : Laid false labels text 47010 ConLecheX86.Text.Version37.fn.ib_nest_frame_sorts 47139 :=
  .of_fast binary_wf (by decide +kernel)

theorem code138 : Laid false labels text 47139 ConLecheX86.Text.Version37.fn.ib_nest_group 47698 :=
  .of_fast binary_wf (by decide +kernel)

theorem code139 : Laid false labels text 47698 ConLecheX86.Text.Version37.fn.ib_nest_holes 47810 :=
  .of_fast binary_wf (by decide +kernel)

theorem code140 : Laid false labels text 47810 ConLecheX86.Text.Version37.fn.ib_nest_inst_type 48130 :=
  .of_fast binary_wf (by decide +kernel)

theorem code141 : Laid false labels text 48130 ConLecheX86.Text.Version37.fn.ib_nest_occ 48673 :=
  .of_fast binary_wf (by decide +kernel)

theorem code142 : Laid false labels text 48673 ConLecheX86.Text.Version37.fn.ib_nest_pos.seg0 49533 :=
  .of_fast binary_wf (by decide +kernel)

theorem code143 : Laid false labels text 49533 ConLecheX86.Text.Version37.fn.ib_nest_pos.seg1 50365 :=
  .of_fast binary_wf (by decide +kernel)

theorem code144 : Laid false labels text 50365 ConLecheX86.Text.Version37.fn.ib_nest_pos.seg2 51297 :=
  .of_fast binary_wf (by decide +kernel)

theorem code145 : Laid false labels text 51297 ConLecheX86.Text.Version37.fn.ib_nest_pos.seg3 51628 :=
  .of_fast binary_wf (by decide +kernel)

theorem code146 : Laid false labels text 51628 ConLecheX86.Text.Version37.fn.ib_nest_root 51781 :=
  .of_fast binary_wf (by decide +kernel)

theorem code147 : Laid false labels text 51781 ConLecheX86.Text.Version37.fn.ib_nest_seeds 51932 :=
  .of_fast binary_wf (by decide +kernel)

theorem code148 : Laid false labels text 51932 ConLecheX86.Text.Version37.fn.ib_nest_state 52572 :=
  .of_fast binary_wf (by decide +kernel)

theorem code149 : Laid false labels text 52572 ConLecheX86.Text.Version37.fn.ib_nest_uniform 52876 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
