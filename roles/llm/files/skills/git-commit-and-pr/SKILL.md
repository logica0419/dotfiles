---
name: git-commit-and-pr
description: Use when committing, pushing, pushing a branch, creating a PR, opening a PR, or handling git commit/push/PR/create PR/push branch workflows.
---

# Git Commit & PR

Only run on explicit request.

1. Merged branch PR → run `cleanup-merged-branch` first.
2. On `main` → devise branch from the changes; ask for confirmation only if the user does not specify the current branch in their request. Otherwise confirm current branch.
3. One commit per focused change (feature/fix/refactor/move/asset/chore), imperative, no prefix — split the different-meaning changes of one file into their own commits. Within a refactor, split by the unit a reviewer would revert (per package or module), keep a cross-cutting rename in its own trailing commit, and verify each commit builds on its own. Commit production code and its tests as separate commits.
4. MUST match VS Code git behavior: `-s` (`git.alwaysSignOff`), `-S` (`commit.enableCommitSigning`, `commit.gpgsign=true`, `gpg.format=ssh`, `user.signingkey`). Stage explicitly; no Smart Commit (`git.enableSmartCommit`).
5. Commit; stop here without explicit push request. When a file is held back, say so and name what the tree depends on it for.
6. Push only on explicit request (`git push -u origin <branch>`); on failure or invalid branch → error. If the branch name is invalid, respond with an error message indicating the branch name is not recognized and suggest valid branch names.
7. PR (only on explicit `create PR` etc.):
   1. If an existing PR covers the branch, stop here.
   2. Else if the branch has no commits ahead of the base, respond that a PR cannot be created without commits.
   3. Else create the PR with `gh pr create --base main --head <branch> --title ... --body ...` (English). Shape the body as `## Summary` (the reason of each change) + `## Test` (the commands run).
   4. When the work spans several semantic steps, cut one branch per step chained to the previous one and open the PRs as a stack with `gh stack`; merge parents before children.
8. Only when auto-merge is enabled for the repository, run `gh pr merge <n> --auto --merge` (never squash), even if PR existed. Conflicts → notify and offer resolutions.
