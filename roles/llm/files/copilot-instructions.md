# Git Safety

- Never commit, push, or create a PR without an explicit request in the current conversation; resuming, continuing, or finishing earlier work is not that request.
- Never post a comment on GitHub without an explicit request in the current conversation.
- Leave the change in the working tree and wait for confirmation; run `git-commit-and-pr` only after that request.
- Never add a "Co-authored-by" trailer to commits, PR titles, descriptions, or comments.

## Agent Loop

- Complete the user's requested task before returning, without stopping after partial tool progress.
- Continue tool calls until the outcome is verified or a real blocker is reached.
- Do not treat progress updates or partial tool results as completion.
- Execute every explicitly requested repetition or step.
