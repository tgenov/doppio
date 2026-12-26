module

public import Doppio.Headline.Process
public import ConLeche.IsModel
public import ConLeche.Frontend.ExportC

/-!
# The statement about the checker's binary

DEFINITION ONLY: one proposition, `Soundness f digest`, about a program file `f`. The theorem of this repository says it
of the checker's binary.

Read before it, in this order: `Doppio/Headline/File.lean` (the file and its headers), `Doppio/Start/Os.lean` (the contract
of the operating system), `Doppio/Start/CommandLine.lean` (the command line), `Doppio/Headline/Process.lean` (how the bytes
run; the entry state; the exit). The words of the conclusion are purely semantic: the parser
(`ConLeche.Frontend.parseChunks`), the constants of a list of declarations (`ConLeche.constantsOf`), set theory
(`ConLeche.SetTheory`), and the definition of a model (`ConLeche.IsModel`, `ConLeche/IsModel.lean`). It does not
mention `con-leche`'s executable checker (`checkDeclsPure`).
-/

@[expose] public section

namespace Doppio

open ConLecheX86.Start (Proc fileArg)
open ConLeche
open ConLeche.Frontend (parseChunks)

universe w

/-- **Semantic soundness of an input byte array `b`**: `parseChunks` reads `b` as a list of declarations that have a
model in every set theory `V`, and none of the constants they declare has type `False` or `Empty`. -/
def HasModel (b : ByteArray) : Prop :=
  ∃ r, parseChunks [b] = .ok r ∧
    ∀ (V : Type w) [SetTheory V],
      (∃ model, IsModel V model (· ∈ constantsOf r.decls.toList)) ∧
      ∀ c ∈ constantsOf r.decls.toList, c.type ≠ .const falseName [] ∧ c.type ≠ .const emptyName []

/-- **The program file `f`, whose SHA-256 is `digest`, answers 0 only for a file that has a model.**

1. The SHA-256 of `f` is `digest`.
2. For every command line (no zero byte inside an argument, fewer than `2 ^ 32` arguments and bytes) there is a state in
   which the operating system starts a process of `f` with that command line.
3. From every such state, every run of the process in which each system call answers comes to its exit; and if the exit
   status is 0, then the command line names a FILE, the process has opened that FILE and has read it to its end, and for
   the bytes `b` that it read, `HasModel b` holds: `parseChunks` reads `b` as a list of declarations, and in every set
   theory `V` these declarations have a model, and none of the constants that they declare has the type `False` or the
   type `Empty`. -/
def Soundness (f : File) (digest : Nat) : Prop :=
  f.sha256 = digest ∧
  (∀ args : List (List UInt8),
    (∀ a ∈ args, 0 ∉ a) → args.length < 2 ^ 32 → (args.map List.length).sum < 2 ^ 32 →
    ∃ p, Entry f args p) ∧
  (∀ (args : List (List UInt8)) (p : Proc), Entry f args p →
    Eventually (step f)
      (fun q => ∃ status, Exits f q status ∧
        (status = 0 → ∃ name fd b,
          fileArg (args.drop 1) = some name ∧ q.input = some ⟨name, fd, b, true⟩ ∧
          HasModel.{w} b))
      p)

end Doppio
