# llm role

- Manage user-scope global instructions and skills under `files/`; `~/.agents` distribution is owned here, not by the `rc` role.
- Manage user-scope model routers under `files/model-routers/`; deploy every `*.model-router.yaml` to `~/.agents/model-routers/`.
- Manage user-scope custom agents under `files/agents/`; deploy every `*.agent.md` to `~/.copilot/agents/`.
- Install all external skills (`explainer`, `explainer-book`, `first-reader`) via `bunx --bun skills add` on every run (no vendoring).
- List every file under `files/` in `tasks/main.yaml`; an unregistered file is never installed.
- Treat `files/` as the source and `~/.copilot/` as the deployed copy.
- Keep Git Safety only in `files/copilot-instructions.md`; do not recreate `files/instructions/git-safety.instructions.md`.
- Sync the edited file there before `chatCustomizationsEvaluations.analyzePrompt`; a stale copy makes the analyzer report conflicts over text the file does not contain.
