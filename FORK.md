# Fork: `tgenov/doppio` (`fork/natop-valid`)

Derived from [leanprover/doppio](https://github.com/leanprover/doppio) (`release-20261224`, Apache-2.0).

## Goals & Design Promises

1. **Zero prelude trust with delta-unfolding fallback (`NATOP-VALID`):**
   - Like upstream Doppio, native `Nat` arithmetic (`Nat.pred`, `Nat.add`, `Nat.sub`, `Nat.mul`, `Nat.pow`, `Nat.beq`, `Nat.ble`) is **never** trusted blindly. Every `Nat.*` operation is certified at declaration time against its defining equations (`nat_op_certify`).
   - **Unlike upstream Doppio**, if a `Nat.*` definition fails certification (non-standard or adversarial prelude), this fork **does not decline** (exit 2). Instead, `nat_op_certify` sets the operation's uncertified bit in `708(%r14)` (the upper 32 bits of `S_LIT_RES`), and installs the definition normally. `reduce_nat`, `nat_op_guard`, `env_facts_ok`, `sg_env`, and `sg_gates` gate native reduction and downstream string/char/dependent-op certification on that bitmask, falling back to ordinary delta unfolding when uncertified, with **near-zero hot-path overhead** (+0.005%) on standard preludes.
   - Consequence:
     - Adversarial poisoned-prelude proofs (e.g. `bad/bad-prelude/nat-add-native.ndjson`) are actively **rejected** (exit 1) when the bogus `Nat.add` fails to prove `False` under delta unfolding.
     - Valid Lean files that happen to define a custom `Nat.add` (without proving `False`) are cleanly **accepted** (exit 0) rather than declined or falsely rejected.

2. **Reject `unsafe`/`partial` declarations:**
   - `checker/asm/pa_decl.s` rejects (`cl_reject`, exit 1) `unsafe`/`partial` definitions and `unsafe` axioms/opaques instead of declining (exit 2).

3. **Model-preserving instruction optimizations:**
   - Includes the verified optimizations in `infer.s`, `whnf.s`, `inst_rev_m.s`, `inst_rev_q.s`, and `defeq.s` (~1.0–1.1% fewer retired user instructions on `Init` and `Mathlib.RingTheory.Ideal.Basic` vs upstream `release-20261224`).

4. **Decoupled semantic soundness statement (`HasModel`):**
   - `Doppio/Headline/Statement.lean` states `Doppio.Soundness` purely in terms of `HasModel` (`parseChunks → IsModel` + no `False`/`Empty`), decoupled from `con-leche`'s executable `checkDeclsPure`.

## Verification Status (100% Machine-Checked)

- **Formal binary soundness (`Doppio.sound`):** **VERIFIED END-TO-END** on `fork/natop-valid` (backed by `tgenov/con-leche@0e61fce622f8296184e6ce466cfe8f0be562d854`).
  - Binary: `checker/bin/doppio` (4,997,936 bytes, reproducible build)
  - SHA-256: `60999d53fa0c130bedc0835938b72053cd82d0a5ef7860059c0061156b8c1765`
  - `bash checker/bytes-layer.sh`: **PASS**
  - `lake build Doppio`: **PASS (21,711 jobs)**
  - `#print axioms Doppio.sound`: `[propext, Classical.choice, Quot.sound]` (0 `sorry`, 0 `native_decide`, 0 `bv_decide`)
- **Lean Arena corpus (444 tests):** **444/444 PASS, 0 WRONG, 0 DECLINE** (including `bad/bad-prelude/nat-add-native.ndjson` → exit 1 REJECT; valid custom-`Nat.add` → exit 0 ACCEPT).
- **Benchmarks (`taskset -c 0 perf stat -e cpu_core/instructions/u`):**
  - `Init`: `3,887,051,814` instructions (`1.845s`, `-42.31 M` / `-1.08%` vs upstream `release-20261224`)
  - `Std`: `7,631,439,341` instructions (`3.176s`)
  - `Mathlib.RingTheory.Ideal.Basic`: `11,171,005,228` instructions (`5.607s`, `-109.82 M` / `-0.97%` vs upstream `release-20261224`)
