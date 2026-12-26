module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code16

The parts from 327 on, before 349, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code327 : Laid false labels text 119876 ConLecheX86.Text.Version37.fn.pa_sort 120035 :=
  .of_fast binary_wf (by decide +kernel)

theorem code328 : Laid false labels text 120035 ConLecheX86.Text.Version37.fn.pa_strval 120152 :=
  .of_fast binary_wf (by decide +kernel)

theorem code329 : Laid false labels text 120152 ConLecheX86.Text.Version37.fn.pf_nat 120496 :=
  .of_fast binary_wf (by decide +kernel)

theorem code330 : Laid false labels text 120496 ConLecheX86.Text.Version37.fn.pg_ind 120666 :=
  .of_fast binary_wf (by decide +kernel)

theorem code331 : Laid false labels text 120666 ConLecheX86.Text.Version37.fn.pg_line.seg0 121925 :=
  .of_fast binary_wf (by decide +kernel)

theorem code332 : Laid false labels text 121925 ConLecheX86.Text.Version37.fn.pg_line.seg1 123091 :=
  .of_fast binary_wf (by decide +kernel)

theorem code333 : Laid false labels text 123091 ConLecheX86.Text.Version37.fn.pg_line.seg2 124062 :=
  .of_fast binary_wf (by decide +kernel)

theorem code334 : Laid false labels text 124062 ConLecheX86.Text.Version37.fn.pg_line.seg3 124290 :=
  .of_fast binary_wf (by decide +kernel)

theorem code335 : Laid false labels text 124290 ConLecheX86.Text.Version37.fn.pg_meta.seg0 125149 :=
  .of_fast binary_wf (by decide +kernel)

theorem code336 : Laid false labels text 125149 ConLecheX86.Text.Version37.fn.pg_meta.seg1 125246 :=
  .of_fast binary_wf (by decide +kernel)

theorem code337 : Laid false labels text 125246 ConLecheX86.Text.Version37.fn.pi_bool 125293 :=
  .of_fast binary_wf (by decide +kernel)

theorem code338 : Laid false labels text 125293 ConLecheX86.Text.Version37.fn.pi_desc 125353 :=
  .of_fast binary_wf (by decide +kernel)

theorem code339 : Laid false labels text 125353 ConLecheX86.Text.Version37.fn.pi_key 125672 :=
  .of_fast binary_wf (by decide +kernel)

theorem code340 : Laid false labels text 125672 ConLecheX86.Text.Version37.fn.pi_natlist 125869 :=
  .of_fast binary_wf (by decide +kernel)

theorem code341 : Laid false labels text 125869 ConLecheX86.Text.Version37.fn.pi_obj 126204 :=
  .of_fast binary_wf (by decide +kernel)

theorem code342 : Laid false labels text 126204 ConLecheX86.Text.Version37.fn.pi_objlist 126482 :=
  .of_fast binary_wf (by decide +kernel)

theorem code343 : Laid false labels text 126482 ConLecheX86.Text.Version37.fn.pi_residual 126604 :=
  .of_fast binary_wf (by decide +kernel)

theorem code344 : Laid false labels text 126604 ConLecheX86.Text.Version37.fn.pi_validate 126737 :=
  .of_fast binary_wf (by decide +kernel)

theorem code345 : Laid false labels text 126737 ConLecheX86.Text.Version37.fn.pilot_nat_add 127014 :=
  .of_fast binary_wf (by decide +kernel)

theorem code346 : Laid false labels text 127014 ConLecheX86.Text.Version37.fn.pin_cv_ok 127127 :=
  .of_fast binary_wf (by decide +kernel)

theorem code347 : Laid false labels text 127127 ConLecheX86.Text.Version37.fn.pin_eq 127736 :=
  .of_fast binary_wf (by decide +kernel)

theorem code348 : Laid false labels text 127736 ConLecheX86.Text.Version37.fn.pin_list_ok.seg0 128652 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
