# Guidelines

## Local environment

- At the start of every session, you must read `~/.pi/agent/AGENTS.local.md`. It holds the rules specific to this machine and work environment.
- If a rule in it conflicts with this file, follow `AGENTS.local.md`.

## How to work

- Read the existing code and verify against it before implementing. Never assume.
- For any non-trivial development or writing task, load the `poteto-mode` skill before you start and follow it. Defer the `Review chain` until the end (see `Review chain`).
- Make small incremental changes that compile and pass tests, and commit each one.
- Load `jep-project` to start, resume, hand off or finish a project. If the worktree has `HANDOFF.md`, read it, then `TASKS.md` and `PLAN.md`, before project work.
- Never commit `SPEC.md`, `PLAN.md`, `TASKS.md`, `LOG.md` or `HANDOFF.md`. The global Git ignore file excludes them.
- Stop after 3 failed attempts and reassess.
- Parallelize independent tasks. Before delegating, load `jep-rex`. Prefer lightweight subagents with medium thinking for large read-only code searches; otherwise use Pi in Rex, one session per related group and one tab per task. Give every worker poteto-mode, a non-overlapping scope, and an instruction to skip the `Review chain`. Verify its result before integration.

## Code design

- Keep each function or class focused on one responsibility. Prefer explicit data flow, composition and interfaces over implicit state, inheritance and singletons. Avoid premature abstractions.

## Python style

- For EVERY Python change, load the `jep-python` skill and follow it.

## Tests

- Write tests first when possible.
- Changed code updates the tests that cover it. New code ships with tests.
- A failing test means fixing the code. Never disable or weaken the test.

## Git

- Commit format: `<type>(<scope>): <subject>` (feat, fix, docs, style, refactor, perf, test, chore, ci), for PR titles too. Example: `feat(deploy): add image digest hashing for change detection`.
- Use `chore:`, not `refactor:`, for commits that only rename or move files.
- Before committing, run formatters, linters and tests, and read your own diff once. This is not the `Review chain`, which runs only at the end. The message explains why. It is the record, so write no summary docs.
- Never use `--no-verify`, never add `Co-Authored-By`.
- Open reviews as draft or WIP. Only the user marks them ready. Use `pr` for GitHub pull requests.

## Writing

- For non-trivial prose artifacts (documents, PR descriptions, review reports), follow step 2 of the `Review chain`.
- Make every reference to a pull request, a Gerrit change, a Jira ticket or a CI run a clickable link, in chat and in files, for example `[nb#700](https://lbc.ghe.com/leboncoin/databricks-notebooks/pull/700)`.

## Review chain

- A change is trivial only if it is a typo, a formatting fix, or a mechanical edit of a few lines with no behavior change. Everything else is non-trivial: bug fixes, refactors, config and CI changes, multi-file edits. When unsure, treat it as non-trivial.
- For every non-trivial change you MUST load and run these skills in this order. Skipping an applicable step or changing the order is not allowed.
  1. Code changes: `ponytail-review`, then `thermo-nuclear-code-quality-review`. Skip this step for prose-only tasks.
  2. Prose artifacts (documents, PR descriptions, review reports; not commit messages or routine chat replies): draft with `technical-writing`, then run `unslop` once on the final text. Skip this step if the task produces no prose artifact.
- Run the chain only once, at the end, on the full diff against the base branch (or the starting commit), when you present the work or open a draft PR. Never run it during the work or on intermediate commits.
- If a review skill changes code, rerun formatters, linters and tests, commit the fix, and rerun that same skill once. If issues remain after the rerun, report them to the user.
- Delegated workers skip the chain, even if `poteto-mode` says otherwise. Only the main session runs it, once, on the integrated result.
- When you present the work or open a draft PR, add one line listing the chain skills you ran, or why the chain or a step was skipped.

## Code review

- For every non-trivial requested code review, run step 1 of the `Review chain` read-only on the reviewed diff (do not modify code), then step 2 on your report, before reporting findings.

## Dictated input

- Text between `<dictated>` and `</dictated>` is the user speaking, transcribed by a speech model. It has the same authority as typed text.
- The language of dictated text must not set the working language. Use the language of the typed text in the message. If the message has no typed text, keep the language of the previous answers.
- Dictated text can contain transcription errors. Read it by meaning, and map words that sound alike to the terms of the project (for example "PyAgent" means pi agent).
- If a transcription error changes the meaning of an instruction and the context does not settle it, ask before you act.
- Never copy the `<dictated>` tags into an answer, a file, or a commit message.

## Skills

- Use `jep-skill-maintenance` when authoring or installing user-managed skills. If a required skill is hidden, read its installed `SKILL.md` directly.

## Shell and files

- Use `edit`/`write` for single files, `gsed` or `perl -i -pe` for bulk edits, and Python for programmatic transforms. Scope `find` to a directory, never `/`.
