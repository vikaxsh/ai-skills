---
name: safe-commit
description: Commit and push git changes only after explicit user approval. Use whenever about to run git commit, git push, gh pr create, or any command that writes to a remote; when the user says "commit", "push", "ship", "open a PR"; or when a workflow would commit on its own.
---

# Safe Commit

Never commit or push without the user's explicit approval for that specific commit or push.

## Steps

1. **Inspect** the working tree:
   - `git status --short`
   - `git diff --stat` (and `git diff --cached --stat` if anything is staged)
   - `git branch --show-current` and `git remote -v`
2. **Check for secrets.** Do not stage `.env`, credential files, private keys, tokens, or `settings.local.json`. If any are in the change set, call them out.
3. **Propose** to the user, in one message:
   - Files to be committed (list them)
   - The commit message (Conventional Commits style: `type(scope): subject`, subject at most 50 chars, body only when the "why" is not obvious)
   - Target: branch, and for a push the remote and remote branch
   - Whether the branch is the default branch (`main`/`master`); if so, suggest a new branch first
4. **Wait** for an explicit "yes" / "approve" / "go ahead". Silence, or approval of something else, is not approval.
5. **Run** exactly what was approved: stage only the listed files (`git add <paths>`, never blind `git add -A`), commit with the approved message, push only if the push was approved.
6. **Report** the result: commit SHA, branch, and remote URL. If a hook or push fails, show the exact error and stop; do not retry with `--no-verify` or `--force` unless the user approves that too.

## Rules

- One approval covers one commit or push. Ask again for each later one.
- Approving a commit does not approve a push. Ask for each separately unless the user approved both together.
- Never `git push --force`, rewrite published history, or delete branches without separate explicit approval.
- Never amend a commit that is already pushed.
