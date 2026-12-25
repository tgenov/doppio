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

theorem code327 : Laid false labels text 119781 ConLecheX86.Text.Version37.fn.pa_sort 119940 :=
  .of_fast binary_wf (by decide +kernel)

theorem code328 : Laid false labels text 119940 ConLecheX86.Text.Version37.fn.pa_strval 120057 :=
  .of_fast binary_wf (by decide +kernel)

theorem code329 : Laid false labels text 120057 ConLecheX86.Text.Version37.fn.pf_nat 120401 :=
  .of_fast binary_wf (by decide +kernel)

theorem code330 : Laid false labels text 120401 ConLecheX86.Text.Version37.fn.pg_ind 120571 :=
  .of_fast binary_wf (by decide +kernel)

theorem code331 : Laid false labels text 120571 ConLecheX86.Text.Version37.fn.pg_line.seg0 121830 :=
  .of_fast binary_wf (by decide +kernel)

theorem code332 : Laid false labels text 121830 ConLecheX86.Text.Version37.fn.pg_line.seg1 122996 :=
  .of_fast binary_wf (by decide +kernel)

theorem code333 : Laid false labels text 122996 ConLecheX86.Text.Version37.fn.pg_line.seg2 123967 :=
  .of_fast binary_wf (by decide +kernel)

theorem code334 : Laid false labels text 123967 ConLecheX86.Text.Version37.fn.pg_line.seg3 124195 :=
  .of_fast binary_wf (by decide +kernel)

theorem code335 : Laid false labels text 124195 ConLecheX86.Text.Version37.fn.pg_meta.seg0 125054 :=
  .of_fast binary_wf (by decide +kernel)

theorem code336 : Laid false labels text 125054 ConLecheX86.Text.Version37.fn.pg_meta.seg1 125151 :=
  .of_fast binary_wf (by decide +kernel)

theorem code337 : Laid false labels text 125151 ConLecheX86.Text.Version37.fn.pi_bool 125198 :=
  .of_fast binary_wf (by decide +kernel)

theorem code338 : Laid false labels text 125198 ConLecheX86.Text.Version37.fn.pi_desc 125258 :=
  .of_fast binary_wf (by decide +kernel)

theorem code339 : Laid false labels text 125258 ConLecheX86.Text.Version37.fn.pi_key 125577 :=
  .of_fast binary_wf (by decide +kernel)

theorem code340 : Laid false labels text 125577 ConLecheX86.Text.Version37.fn.pi_natlist 125774 :=
  .of_fast binary_wf (by decide +kernel)

theorem code341 : Laid false labels text 125774 ConLecheX86.Text.Version37.fn.pi_obj 126109 :=
  .of_fast binary_wf (by decide +kernel)

theorem code342 : Laid false labels text 126109 ConLecheX86.Text.Version37.fn.pi_objlist 126387 :=
  .of_fast binary_wf (by decide +kernel)

theorem code343 : Laid false labels text 126387 ConLecheX86.Text.Version37.fn.pi_residual 126509 :=
  .of_fast binary_wf (by decide +kernel)

theorem code344 : Laid false labels text 126509 ConLecheX86.Text.Version37.fn.pi_validate 126642 :=
  .of_fast binary_wf (by decide +kernel)

theorem code345 : Laid false labels text 126642 ConLecheX86.Text.Version37.fn.pilot_nat_add 126919 :=
  .of_fast binary_wf (by decide +kernel)

theorem code346 : Laid false labels text 126919 ConLecheX86.Text.Version37.fn.pin_cv_ok 127032 :=
  .of_fast binary_wf (by decide +kernel)

theorem code347 : Laid false labels text 127032 ConLecheX86.Text.Version37.fn.pin_eq 127641 :=
  .of_fast binary_wf (by decide +kernel)

theorem code348 : Laid false labels text 127641 ConLecheX86.Text.Version37.fn.pin_list_ok.seg0 128557 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
