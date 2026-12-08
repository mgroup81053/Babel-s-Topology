# Babel's Topology

Which combinations of topological properties can a single space realize? For each yes/no combination, I aim either to construct a space with exactly those answers or to prove that no such space exists. An empty folder marks a region I have yet to explore.

## Property definitions

I record each property's definition in [Definitions.lean](Definitions.lean) at the repository root. Both branches for a property use that same definition. Coverage checks count only paths in the yes/no tree.

## Reading the tree

Each level asks about one property in a fixed order. For a property named `P`, the folder `P/` takes the yes branch and `¬P/` takes the no branch. Read a path from the root as a conjunction. For instance, `T₀/¬T₁/` asks about spaces that are T₀ and are not T₁. The path itself poses the question.

| What you find at a path | How to read it |
| --- | --- |
| An empty branch folder | I have yet to explore this prefix. All remaining choices are open for investigation. |
| Two child branches | Continue with the next property. Each child inherits every choice above it. |
| `notes.lean` | Optional remarks about this path. If this is the only file in a leaf folder, the prefix has been examined and its verdict is still pending. |
| `P/¬P.lean` | Under the preceding choices, no space can satisfy P. Close this branch at any depth. |
| `¬P/P.lean` | Under the preceding choices, no space can fail P. Close this branch at any depth. |
| `P/example.lean` or `¬P/example.lean` | At full depth, this file constructs one space and verifies every choice along the path, including the final one. |

Here `P` stands for the property at the current level. A proof closing a branch covers every extension of that path. The filename `example.lean` is the same for either final choice.

Use the same filename, `notes.lean`, at any depth. Create it only when there is something to add. Write prose in Lean comments (`-- …` or `/- … -/`). Notes may accompany child folders, an impossibility proof, or a verified example. Only verdict files count toward classification.

Git does not track empty directories. To publish an unexplored branch on GitHub, use an empty `.gitkeep` as its only file. Read that folder exactly as an empty one. Once work begins, replace the placeholder with a note, verdict, or child branches as appropriate. When splitting a prefix, account for both children. If one child has yet to be created, count it as unexplored. An absent descendant below an impossibility proof is already covered by that proof.

## Changing the property list

Version the list whenever its order, definitions, or scope changes. Recheck the affected evidence. When appending one property while keeping the old definitions and scope, split each old combination into two extensions. An old impossibility proof covers both. An old example can be assigned to an extension once its value for the new property has been proved. Recalculate coverage for the new version.
