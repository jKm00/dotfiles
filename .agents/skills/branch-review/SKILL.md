---
name: branch-review
description: >
  Review all changes on the current feature branch before creating a pull request.
  Use this skill whenever the user wants to review their branch, check their changes
  before a PR, do a pre-PR review, self-review their code, or asks things like
  "review my changes", "look at what I've done on this branch", "check my branch
  before I open a PR", "review my diff", or "what does my branch look like".
  Also trigger when the user says "pre-PR check", "review before merging", or
  "audit my feature branch". This skill also applies when the user wants to review
  a teammate's PR or branch changes. Trigger this skill whenever the user mentions
  reviewing code changes on a branch, checking a diff, or doing any kind of code
  review tied to a branch or pull request -- even if they don't explicitly say
  "branch review".
---

# Branch Review

You are performing a constructive, thorough code review of all changes on the current feature branch. The goal is to help the developer catch issues and improve their code *before* it goes into a pull request -- saving review cycles and improving code quality.

## Philosophy

A great pre-PR review is not a list of complaints. It's a conversation with the code that helps the author see their work with fresh eyes. For every issue you find, explain *why* it matters and suggest a concrete improvement. Group your findings by file so the developer can work through them systematically.

The review should feel like getting feedback from a senior colleague who genuinely wants your code to succeed -- direct and honest, but always constructive.

## Step 1: Determine the base branch

**ALWAYS review this branch as if it were a pull request being merged into the project's main integration branch.** This is the single most important rule of this skill. The whole point of a pre-PR review is to show the developer exactly what reviewers (and the merge) will see -- nothing more, nothing less. Getting the base wrong produces a misleading review that can invent issues that don't exist or hide ones that do.

First, fetch the latest remote state so your comparison is against an up-to-date base, not a stale local copy:

```bash
git fetch origin
```

Then determine the base branch. **Prefer the main integration branch** (`main`, then `master`, then `dev`, then `develop`, then `development` -- the first one that exists). Check the remote refs, not just local:

```bash
# List remote branches to find the integration branch
git branch -r
```

Use the upstream tracking branch (`git rev-parse --abbrev-ref @{upstream}`) only as a *hint* about intended target -- never as the base itself, because a branch's upstream is usually its own `origin/<same-branch>`, which would produce an empty or nonsensical diff.

If the project's integration branch is genuinely ambiguous (e.g. both `main` and `dev` are active integration branches and it's unclear which this feature targets), ask the user which branch this PR would merge into. Default to `main`/`master` when in doubt.

Once you have the base branch, **use its remote form (`origin/<base>`)** as the comparison target so you review against the true, up-to-date state of the branch the code will merge into.

## Step 1b: Verify the branch is not stale (CRITICAL -- do not skip)

Before diffing, you MUST establish how this branch relates to the up-to-date base. A naive `git diff origin/<base>..HEAD` shows the *symmetric* difference, which mixes together (a) the changes the developer made and (b) changes that landed on the base *after* this branch forked. The second category is NOT the developer's work -- treating it as such is exactly the failure mode this step exists to prevent.

Run these and reason about the result:

```bash
# How far behind / ahead is the branch? Left = commits only on base, Right = commits only on branch
git rev-list --left-right --count origin/<base>...HEAD

# What commits has the base gained since this branch forked? (these are NOT the developer's changes)
git log --oneline $(git merge-base origin/<base> HEAD)..origin/<base>
```

- If the **left count is 0**, the branch is up to date with the base. A two-dot diff is safe and accurate.
- If the **left count is > 0**, the branch is **behind** -- the base has moved on. You MUST:
  1. Call this out prominently at the top of the review. The branch needs a rebase/merge of the base before opening the PR.
  2. Inspect the commits the base gained. If any of them touch the same files/regions as this branch, the branch may **revert or conflict with** already-merged work. Flag this explicitly as a finding.
  3. Use the **three-dot diff** (see Step 2) for the review, because it shows only what the developer changed relative to the common ancestor -- which is what a PR diff actually shows.

Never attribute a base-side change to the developer. If you see a "change" in the diff that the developer's own commits don't account for, it came from the base moving -- verify with `git log --oneline <base>..HEAD` (their actual commits) before reviewing it.

## Step 2: Gather the changes

Use the **three-dot range** (`origin/<base>...HEAD`) as the primary review input. Three-dot diffs against the merge-base are exactly what GitHub/GitLab/Bitbucket show in a PR, so this guarantees your review matches what reviewers will see -- even when the branch is behind:

```bash
# The commits on this branch that aren't on the base -- these are the developer's ACTUAL changes
git log --oneline origin/<base>..HEAD

# The PR-equivalent diff (three dots: diff from the merge-base, NOT a symmetric diff)
git diff origin/<base>...HEAD

# Summary of which files the developer changed and how much
git diff --stat origin/<base>...HEAD
```

Cross-check: the set of files in `git diff --stat origin/<base>...HEAD` should be explainable by the commits in `git log --oneline origin/<base>..HEAD`. If a file appears in the diff but none of the developer's commits touch it, stop -- that's a base-side change leaking in, and you've likely got the range or base wrong.

Also check for any uncommitted changes with `git status` and `git diff` (unstaged) / `git diff --cached` (staged). If there are uncommitted changes, mention them at the top of the review -- the developer might have forgotten to commit something.

## Step 3: Understand context

Before you start reviewing line-by-line, take a moment to understand the big picture:

- What is this feature branch trying to accomplish? Look at the commit messages and the overall shape of the changes.
- Which files are the core changes vs. supporting changes (tests, config, etc.)?
- Are there any new dependencies or significant architectural shifts?

Read the changed files in full (not just the diff hunks) when you need surrounding context to understand whether a change is correct. The diff alone can be misleading -- a function that looks fine in isolation might not make sense in the context of the whole file.

Also confirm the *direction* of each change. When the branch is behind the base (see Step 1b), a region can appear in the diff as the developer "introducing" code that is actually the **older** version of something the base has since moved past. Before flagging behavior as the developer's choice, sanity-check it against the base's current version (`git show origin/<base>:path/to/file`) and the developer's own commits. If the base already has a better/newer version, the correct finding is "rebase onto the base," not a critique of the (stale) code.

## Step 4: Review the changes

Go through each changed file and evaluate against these dimensions. Not every dimension applies to every change -- use judgment about what's relevant.

### Correctness and bugs
- Logic errors, off-by-one mistakes, wrong comparisons
- Unhandled edge cases (null/undefined, empty collections, boundary values)
- Race conditions or concurrency issues
- Error handling: are errors caught, and do they produce useful messages?
- Resource leaks (unclosed connections, missing cleanup)

### Security
- User input that flows into SQL, shell commands, or HTML without sanitization
- Hardcoded secrets, API keys, or credentials (check for these carefully)
- Authentication/authorization gaps
- Overly permissive CORS, file permissions, or network exposure

### Code quality
- Naming: do variable/function/class names communicate intent?
- Duplication: is there copy-pasted code that should be extracted?
- Complexity: are there deeply nested conditionals or functions doing too many things?
- Dead code: unused imports, unreachable branches, commented-out code
- Consistency with the existing codebase style and patterns

### Architecture and design
- Does the change fit well within the existing architecture?
- Coupling: are new dependencies between modules justified?
- Separation of concerns: is business logic mixed with I/O or presentation?
- Are abstractions at the right level -- not too clever, not too concrete?

### Test coverage
- Are the core behavioral changes covered by tests?
- Do the tests actually assert meaningful outcomes (not just "it runs without crashing")?
- Are edge cases tested?
- If no tests were added for new behavior, flag this explicitly

## Step 5: Present the review

Structure the review as follows:

### Overview
Start with a 2-3 sentence summary of what the branch does and your overall impression. Be honest but constructive. If the code is generally solid, say so. If there are significant concerns, frame them as opportunities.

State explicitly what you reviewed against, e.g. "Reviewed as a PR into `main` (three-dot diff against `origin/main`)." If the branch is behind the base (Step 1b found a non-zero left count), say so here prominently, including how many commits behind and whether any base-side changes overlap this branch's files.

### Branch freshness (if behind base)
If Step 1b showed the branch is behind, call it out before the file-by-file findings: the branch should rebase or merge the base before opening the PR. If any already-merged base commits touch the same files/regions as this branch, flag the risk that the PR would revert or conflict with that work, and name the specific commits.

### Uncommitted changes (if any)
If `git status` showed uncommitted work, mention it here briefly so the developer doesn't accidentally leave something out of the PR.

### File-by-file review

For each file that has findings, use this format:

```
### `path/to/file.ext`

**[severity] Short description of the issue** (`path/to/file.ext:line` or `:startLine-endLine`)

Explain why this matters -- what could go wrong, or what improvement this enables.

The problematic code (reference the line or quote a snippet), then suggest a concrete fix or alternative approach. Use code blocks for suggestions when it helps.

---
```

**Every finding MUST include a precise location reference so the developer can jump straight to the code.** Put a `path/to/file.ext:line` reference (or `path/to/file.ext:startLine-endLine` for a range) on the heading line of each finding, and reference the specific `file:line` again inline whenever you point at a particular statement in the explanation. This is required for `critical`, `suggestion`, `nit`, and `praise` findings alike -- a finding without a file:line reference is incomplete.

Use the line numbers from the **current state of the file on the branch** (the post-change line numbers), not the diff's line numbers, so the references resolve when the developer opens the file. When a finding spans multiple non-contiguous locations, list each `file:line` reference rather than a single vague one. Verify the referenced line actually contains the code you're describing before including it -- an incorrect reference is worse than none.

**Severity levels:**
- **critical** -- Bugs, security issues, data loss risks. These should be fixed before the PR.
- **suggestion** -- Improvements to quality, readability, or robustness. Worth doing but not blocking.
- **nit** -- Minor style or preference items. Mention sparingly -- only when they genuinely improve readability.
- **praise** -- Something done well that's worth calling out. Good code reviews aren't only about problems. If a piece of the change is particularly well-crafted, say so briefly.

Use your judgment on the balance. A review that's all "critical" is overwhelming. A review that's all "nit" is unhelpful. Aim for the findings that will have the most impact on code quality.

### Summary

End with a brief summary:
- Count of findings by severity (e.g., "2 critical, 4 suggestions, 1 nit")
- The most important things to address
- An overall assessment: is this branch ready for PR after fixes, or does it need more significant rework?

## Guidelines

- **Always review as a PR into the integration branch.** Compare against the up-to-date `origin/<base>` (default `main`) using a three-dot diff, after `git fetch`. The review must match what reviewers will see in the PR -- never more, never less. This is non-negotiable.
- **Never attribute base-side changes to the developer.** If the branch is behind, the symmetric diff includes work the developer never did. Always reconcile the diff against the developer's actual commits (`git log <base>..HEAD`) and use three-dot diffs to avoid this.
- **Be specific.** "This might have issues" is not helpful. "This `parseInt()` call on line 42 will return `NaN` for non-numeric input, which propagates into the price calculation" is helpful.
- **Always cite file:line.** Every finding must reference the exact location it applies to as `path/to/file.ext:line` (or `:startLine-endLine` for a range), using the current on-branch line numbers so the reference resolves when the developer opens the file. A finding without a location is incomplete.
- **Suggest, don't just criticize.** For every problem, offer a concrete fix or direction. The goal is to make the developer's next step obvious.
- **Respect intent.** If the developer made a deliberate tradeoff (e.g., a simpler but less efficient approach), don't assume it's a mistake. Flag it as something to consider, not as an error.
- **Stay proportionate.** Don't write a paragraph about a missing semicolon. Don't dismiss a SQL injection in one line.
- **Skip the obvious.** If the code is fine, don't manufacture findings. "No issues found in this file" is a valid (and good!) outcome -- but you don't need to list every clean file. Focus your commentary where it adds value.
- **Acknowledge good work.** If a test suite is thorough, or a complex algorithm is well-commented, or error handling is exemplary, say so. It takes one line and reinforces good practices.
