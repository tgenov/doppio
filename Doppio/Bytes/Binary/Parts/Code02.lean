module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code02

The parts from 34 on, before 59, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code34 : Laid false labels text 14921 ConLecheX86.Text.Version37.fn.former_never_zero 15093 :=
  .of_fast binary_wf (by decide +kernel)

theorem code35 : Laid false labels text 15093 ConLecheX86.Text.Version37.fn.ensure_sort 15125 :=
  .of_fast binary_wf (by decide +kernel)

theorem code36 : Laid false labels text 15125 ConLecheX86.Text.Version37.fn.entry_layout.seg0 16356 :=
  .of_fast binary_wf (by decide +kernel)

theorem code37 : Laid false labels text 16356 ConLecheX86.Text.Version37.fn.entry_layout.seg1 17894 :=
  .of_fast binary_wf (by decide +kernel)

theorem code38 : Laid false labels text 17894 ConLecheX86.Text.Version37.fn.entry_layout.seg2 19095 :=
  .of_fast binary_wf (by decide +kernel)

theorem code39 : Laid false labels text 19095 ConLecheX86.Text.Version37.fn.entry_layout.seg3 20500 :=
  .of_fast binary_wf (by decide +kernel)

theorem code40 : Laid false labels text 20500 ConLecheX86.Text.Version37.fn.entry_layout.seg4 20775 :=
  .of_fast binary_wf (by decide +kernel)

theorem code41 : Laid false labels text 20775 ConLecheX86.Text.Version37.fn.env_facts_ok 21047 :=
  .of_fast binary_wf (by decide +kernel)

theorem code42 : Laid false labels text 21047 ConLecheX86.Text.Version37.fn.env_find 21149 :=
  .of_fast binary_wf (by decide +kernel)

theorem code43 : Laid false labels text 21149 ConLecheX86.Text.Version37.fn.env_find_proj 21202 :=
  .of_fast binary_wf (by decide +kernel)

theorem code44 : Laid false labels text 21202 ConLecheX86.Text.Version37.fn.env_find_table 21246 :=
  .of_fast binary_wf (by decide +kernel)

theorem code45 : Laid false labels text 21246 ConLecheX86.Text.Version37.fn.env_install_axiom 21279 :=
  .of_fast binary_wf (by decide +kernel)

theorem code46 : Laid false labels text 21279 ConLecheX86.Text.Version37.fn.env_install_block 21337 :=
  .of_fast binary_wf (by decide +kernel)

theorem code47 : Laid false labels text 21337 ConLecheX86.Text.Version37.fn.env_install_cv 21519 :=
  .of_fast binary_wf (by decide +kernel)

theorem code48 : Laid false labels text 21519 ConLecheX86.Text.Version37.fn.env_install_defn 21571 :=
  .of_fast binary_wf (by decide +kernel)

theorem code49 : Laid false labels text 21571 ConLecheX86.Text.Version37.fn.env_install_opaque 21607 :=
  .of_fast binary_wf (by decide +kernel)

theorem code50 : Laid false labels text 21607 ConLecheX86.Text.Version37.fn.env_install_quot 22559 :=
  .of_fast binary_wf (by decide +kernel)

theorem code51 : Laid false labels text 22559 ConLecheX86.Text.Version37.fn.env_install_thm 22595 :=
  .of_fast binary_wf (by decide +kernel)

theorem code52 : Laid false labels text 22595 ConLecheX86.Text.Version37.fn.env_lit_res 23001 :=
  .of_fast binary_wf (by decide +kernel)

theorem code53 : Laid false labels text 23001 ConLecheX86.Text.Version37.fn.eta_cert 23265 :=
  .of_fast binary_wf (by decide +kernel)

theorem code54 : Laid false labels text 23265 ConLecheX86.Text.Version37.fn.former_sort_loop 23374 :=
  .of_fast binary_wf (by decide +kernel)

theorem code55 : Laid false labels text 23374 ConLecheX86.Text.Version37.fn.fr_main 23547 :=
  .of_fast binary_wf (by decide +kernel)

theorem code56 : Laid false labels text 23547 ConLecheX86.Text.Version37.fn.fr_parse 23902 :=
  .of_fast binary_wf (by decide +kernel)

theorem code57 : Laid false labels text 23902 ConLecheX86.Text.Version37.fn.fr_reset_ids 24093 :=
  .of_fast binary_wf (by decide +kernel)

theorem code58 : Laid false labels text 24093 ConLecheX86.Text.Version37.fn.has_loose_bvar 24753 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
