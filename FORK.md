# Fork: `tgenov/doppio` (`fork/natop-valid`)

Derived from [leanprover/doppio](https://github.com/leanprover/doppio) (`release-20261224`, Apache-2.0).

## Goals & Design Promises

1. **Zero prelude trust with delta-unfolding fallback (`NATOP-VALID`):**
   - Like upstream Doppio, native `Nat` arithmetic (`Nat.add`, `Nat.sub`, `Nat.mul`, `Nat.pow`, `Nat.beq`, `Nat.ble`, `Nat.pred`, `Nat.div`, `Nat.mod`) is **never** trusted blindly. Every `Nat.*` operation is certified at declaration time against its defining equations (`nat_op_certify` / `div_mod_pin`).
   - **Unlike upstream Doppio**, if a `Nat.*` definition fails certification (non-standard or adversarial prelude), this fork **does not decline** (exit 2). Instead, it clears the operation's builtin tag bits (`20(%r15,%name,4) & ~31`) and installs the definition normally, so all native reduction dispatch sites (`whnf`, `wm_run`, `wm_head`, `lazy_delta`, `reduce_nat`, `proj_mask`, `unfold_def`) automatically fall back to ordinary delta unfolding with **zero hot-path overhead** on standard preludes.
   - Consequence:
     - Adversarial poisoned-prelude proofs (e.g. `bad/bad-prelude/nat-add-native.ndjson`) are actively **rejected** (exit 1) when the bogus `Nat.add` fails to prove `False` under delta unfolding.
     - Valid Lean files that happen to define a custom `Nat.add` (without proving `False`) are cleanly **accepted** (exit 0) rather than declined or falsely rejected.

2. **Reject `unsafe`/`partial` declarations:**
   - `checker/asm/pa_decl.s` rejects (`cl_reject`, exit 1) `unsafe`/`partial` definitions and `unsafe` axioms/opaques instead of declining (exit 2).

3. **Model-preserving instruction optimizations:**
   - Includes the verified optimizations in `infer.s`, `whnf.s`, `inst_rev_m.s`, `inst_rev_q.s`, and `defeq.s` (~1.0–1.1% fewer retired user instructions on `Init` and `Mathlib.RingTheory.Ideal.Basic` vs upstream `release-20261224`).

4. **Decoupled semantic soundness statement (`HasModel`):**
   - `Doppio/Headline/Statement.lean` states `Doppio.Soundness` purely in terms of `HasModel` (`parseChunks → IsModel` + no `False`/`Empty`), decoupled from `con-leche`'s executable `checkDeclsPure`.

## Verification Status & Assumptions (Explicit)

- **Verified on branch `opt/infer-whnf-padecl` (commit `115f120`):**
  - All optimizations (`infer.s`, `whnf.s`, `inst_rev_m.s`, `inst_rev_q.s`, `defeq.s`), the `pa_decl.s` rejection fixes, and the decoupled `Doppio.Soundness` statement are **100% machine-checked** (`lake build Doppio` green, `#print axioms Doppio.sound = [propext, Classical.choice, Quot.sound]`, 0 `sorry`, 0 `native_decide`).
- **On this branch (`fork/natop-valid`):**
  - The `NATOP-VALID` delta-fallback change in `checker/asm/nat_op_certify.s` and `checker/asm/div_mod_pin.s` is **not yet formally re-proved** in `ConLecheX86` / `Doppio.sound`.
  - Proving `NATOP-VALID` end-to-end against `HasModel` requires generalizing `ConLeche.Model.Env.Laws.NatOps` (and `ConLecheX86`'s `NatPins`/`ReduceNat` proofs) so `NatOps` is gated on per-op certification rather than all installed `natOpNames`.
  - Until those Lean proofs are updated, `checker/bin/doppio` on `fork/natop-valid` should be treated as an **unverified fork binary** (with the verified base at `opt/infer-whnf-padecl`).
