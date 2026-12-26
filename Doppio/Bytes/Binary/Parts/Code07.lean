module

public import Doppio.Bytes.Fast
public import Doppio.Bytes.Binary.Data
public import Doppio.Bytes.Binary.Symbols
public import Doppio.Bytes.Binary.Texts
import all ConLecheX86Text.Version37

/-!
# A text over the bytes of its section: Code07

The parts from 150 on, before 177, of the 580 parts of `Doppio.Bytes.Binary.checkerCode`, laid over the section
`text`. Lean's kernel checks each theorem by evaluation.

Written by `bytes_parts.lean`; not to be edited.
-/

public section

namespace Doppio.Bytes.Binary

theorem code150 : Laid false labels text 52876 ConLecheX86.Text.Version37.fn.ib_open_pis 53036 :=
  .of_fast binary_wf (by decide +kernel)

theorem code151 : Laid false labels text 53036 ConLecheX86.Text.Version37.fn.ib_param_levels 53144 :=
  .of_fast binary_wf (by decide +kernel)

theorem code152 : Laid false labels text 53144 ConLecheX86.Text.Version37.fn.ib_params_ok 53258 :=
  .of_fast binary_wf (by decide +kernel)

theorem code153 : Laid false labels text 53258 ConLecheX86.Text.Version37.fn.ib_pi_binders 53347 :=
  .of_fast binary_wf (by decide +kernel)

theorem code154 : Laid false labels text 53347 ConLecheX86.Text.Version37.fn.ib_read_block.seg0 54256 :=
  .of_fast binary_wf (by decide +kernel)

theorem code155 : Laid false labels text 54256 ConLecheX86.Text.Version37.fn.ib_read_block.seg1 54263 :=
  .of_fast binary_wf (by decide +kernel)

theorem code156 : Laid false labels text 54263 ConLecheX86.Text.Version37.fn.ib_rec_fire 54665 :=
  .of_fast binary_wf (by decide +kernel)

theorem code157 : Laid false labels text 54665 ConLecheX86.Text.Version37.fn.ib_rec_k_expected 54761 :=
  .of_fast binary_wf (by decide +kernel)

theorem code158 : Laid false labels text 54761 ConLecheX86.Text.Version37.fn.ib_rec_target 54854 :=
  .of_fast binary_wf (by decide +kernel)

theorem code159 : Laid false labels text 54854 ConLecheX86.Text.Version37.fn.ib_rec_ty_check 55152 :=
  .of_fast binary_wf (by decide +kernel)

theorem code160 : Laid false labels text 55152 ConLecheX86.Text.Version37.fn.ib_reduce_members 55506 :=
  .of_fast binary_wf (by decide +kernel)

theorem code161 : Laid false labels text 55506 ConLecheX86.Text.Version37.fn.ib_replace_apps 56263 :=
  .of_fast binary_wf (by decide +kernel)

theorem code162 : Laid false labels text 56263 ConLecheX86.Text.Version37.fn.ib_replace_fvars.seg0 57074 :=
  .of_fast binary_wf (by decide +kernel)

theorem code163 : Laid false labels text 57074 ConLecheX86.Text.Version37.fn.ib_replace_fvars.seg1 57250 :=
  .of_fast binary_wf (by decide +kernel)

theorem code164 : Laid false labels text 57250 ConLecheX86.Text.Version37.fn.ib_rule_binds 57277 :=
  .of_fast binary_wf (by decide +kernel)

theorem code165 : Laid false labels text 57277 ConLecheX86.Text.Version37.fn.ib_rule_out_all 57462 :=
  .of_fast binary_wf (by decide +kernel)

theorem code166 : Laid false labels text 57462 ConLecheX86.Text.Version37.fn.ib_rule_reads 57657 :=
  .of_fast binary_wf (by decide +kernel)

theorem code167 : Laid false labels text 57657 ConLecheX86.Text.Version37.fn.ib_stream_closed 57734 :=
  .of_fast binary_wf (by decide +kernel)

theorem code168 : Laid false labels text 57734 ConLecheX86.Text.Version37.fn.ib_stream_k_check 57863 :=
  .of_fast binary_wf (by decide +kernel)

theorem code169 : Laid false labels text 57863 ConLecheX86.Text.Version37.fn.ib_stream_nested_ok 58279 :=
  .of_fast binary_wf (by decide +kernel)

theorem code170 : Laid false labels text 58279 ConLecheX86.Text.Version37.fn.ib_stream_recs_check 58433 :=
  .of_fast binary_wf (by decide +kernel)

theorem code171 : Laid false labels text 58433 ConLecheX86.Text.Version37.fn.ib_stream_rules_check 58659 :=
  .of_fast binary_wf (by decide +kernel)

theorem code172 : Laid false labels text 58659 ConLecheX86.Text.Version37.fn.ib_stream_rules_shape 58722 :=
  .of_fast binary_wf (by decide +kernel)

theorem code173 : Laid false labels text 58722 ConLecheX86.Text.Version37.fn.ib_strip_pis 58882 :=
  .of_fast binary_wf (by decide +kernel)

theorem code174 : Laid false labels text 58882 ConLecheX86.Text.Version37.fn.ib_struct_ctor_resid 59064 :=
  .of_fast binary_wf (by decide +kernel)

theorem code175 : Laid false labels text 59064 ConLecheX86.Text.Version37.fn.ib_struct_proj_bodies 59315 :=
  .of_fast binary_wf (by decide +kernel)

theorem code176 : Laid false labels text 59315 ConLecheX86.Text.Version37.fn.ib_struct_used_later 59358 :=
  .of_fast binary_wf (by decide +kernel)

end Doppio.Bytes.Binary
