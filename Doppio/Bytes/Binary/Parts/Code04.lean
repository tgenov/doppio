module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code04

The parts from 88 on, before 108, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code88 : Laid false labels text 31398 ConLecheX86.Text.Version37.fn.ib_class_gen_pieces.seg0 32145 :=
  .of_fast binary_wf (by decide +kernel)

theorem code89 : Laid false labels text 32145 ConLecheX86.Text.Version37.fn.ib_class_gen_pieces.seg1 32164 :=
  .of_fast binary_wf (by decide +kernel)

theorem code90 : Laid false labels text 32164 ConLecheX86.Text.Version37.fn.ib_class_gen_rec_ty 32431 :=
  .of_fast binary_wf (by decide +kernel)

theorem code91 : Laid false labels text 32431 ConLecheX86.Text.Version37.fn.ib_class_gen_rule.seg0 33301 :=
  .of_fast binary_wf (by decide +kernel)

theorem code92 : Laid false labels text 33301 ConLecheX86.Text.Version37.fn.ib_class_gen_rule.seg1 33380 :=
  .of_fast binary_wf (by decide +kernel)

theorem code93 : Laid false labels text 33380 ConLecheX86.Text.Version37.fn.ib_class_majors 33637 :=
  .of_fast binary_wf (by decide +kernel)

theorem code94 : Laid false labels text 33637 ConLecheX86.Text.Version37.fn.ib_class_minor_slot 33715 :=
  .of_fast binary_wf (by decide +kernel)

theorem code95 : Laid false labels text 33715 ConLecheX86.Text.Version37.fn.ib_class_minor_ty 34393 :=
  .of_fast binary_wf (by decide +kernel)

theorem code96 : Laid false labels text 34393 ConLecheX86.Text.Version37.fn.ib_class_prefix_binders 34637 :=
  .of_fast binary_wf (by decide +kernel)

theorem code97 : Laid false labels text 34637 ConLecheX86.Text.Version37.fn.ib_class_read 34967 :=
  .of_fast binary_wf (by decide +kernel)

theorem code98 : Laid false labels text 34967 ConLecheX86.Text.Version37.fn.ib_class_read_minor 35496 :=
  .of_fast binary_wf (by decide +kernel)

theorem code99 : Laid false labels text 35496 ConLecheX86.Text.Version37.fn.ib_class_read_slots 36043 :=
  .of_fast binary_wf (by decide +kernel)

theorem code100 : Laid false labels text 36043 ConLecheX86.Text.Version37.fn.ib_class_rec_tys_ok 36544 :=
  .of_fast binary_wf (by decide +kernel)

theorem code101 : Laid false labels text 36544 ConLecheX86.Text.Version37.fn.ib_class_rules_ok 37196 :=
  .of_fast binary_wf (by decide +kernel)

theorem code102 : Laid false labels text 37196 ConLecheX86.Text.Version37.fn.ib_class_seeds 37462 :=
  .of_fast binary_wf (by decide +kernel)

theorem code103 : Laid false labels text 37462 ConLecheX86.Text.Version37.fn.ib_class_stream_recs 37513 :=
  .of_fast binary_wf (by decide +kernel)

theorem code104 : Laid false labels text 37513 ConLecheX86.Text.Version37.fn.ib_classes_ctors 38088 :=
  .of_fast binary_wf (by decide +kernel)

theorem code105 : Laid false labels text 38088 ConLecheX86.Text.Version37.fn.ib_classes_nfs 38235 :=
  .of_fast binary_wf (by decide +kernel)

theorem code106 : Laid false labels text 38235 ConLecheX86.Text.Version37.fn.ib_close_tele 38397 :=
  .of_fast binary_wf (by decide +kernel)

theorem code107 : Laid false labels text 38397 ConLecheX86.Text.Version37.fn.ib_cons_ctors 38594 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
