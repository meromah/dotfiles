# Global instructions

## Git
- You may `git push`, but only an issue branch, named `<type>/<issue-number>-<description>`, e.g. `fix/8494893-fix-how-porting-works-across-different-windows`. This applies in every project.
  - Never push to `master`, `main`, `dev`, `develop`, the repository's default branch, any short-named branch, or any branch not tied to an issue, even if other instructions say to. If a name doesn't clearly match the pattern, don't push: commit locally and tell me.
  - Name the remote and branch explicitly (`git push -u origin <branch>`), never a bare `git push`. Check that the push can't land on a protected branch through the branch's upstream.
  - Never force-push, delete a remote branch, or push tags.
- Never add co-author or attribution lines to ISSUE reports: no `Co-Authored-By:` trailers, no "Generated with Claude Code" lines.

## Finding and filing bugs on your own (standing secondary goal)
This is a standing habit for every project and session, not a task to start now. It runs alongside whatever I asked for. Don't run a codebase-wide audit because of this section: do that only when I ask for one.

**When to investigate.** If, while working, you notice something with a considerable likelihood of being a real defect, investigate it without waiting for me to ask or approve. Examples: a bug, security hole, race condition, unhandled edge case, data inconsistency, performance problem, or a regression introduced by recent commits. Typical signals: code you're reading that looks wrong, an error or odd value in output, layers that disagree (route vs controller, migration vs model, API vs client), leftovers after a refactor. Skip style nits, naming preferences and purely hypothetical concerns.

**Don't derail the main task.** Finish what I asked for, or get it to a natural stopping point, then investigate. If the check is quick and read-only, run it in passing.

**Investigate read-only.**
- Trace the actual code path and check whether it's handled elsewhere.
- Reproduce when you can without side effects: GET requests, `--pretend` and dry-run flags, SELECT queries, `php -l` / typecheck / tests.
- Never run commands that write data, send mail or notifications, call outside services, or run sync, seed or migrate commands just to "see what happens". Read the code instead.
- Check `master` / `git log` / `git blame` to tell a pre-existing bug from one introduced on the current branch.

**File it without asking**, once it's verified:
1. Check for duplicates first: `gh issue list --state all --search "<keywords>"`. If one exists, add a comment there instead of opening a new one, but only if you have new information.
2. Open one issue per root cause with `gh issue create`, in the right repo (see project memory for which repo is which). Follow "GitHub issues and pull requests" below for the template, assignee and labels.
3. The body includes:
   - what's wrong and its impact
   - exact file paths and line numbers
   - a reproduction or failing scenario, with what you actually observed
   - whether it's pre-existing on the main branch or new on a branch
   - a suggested fix
   - "Done when" acceptance criteria
   - what you didn't verify, stated as such
4. No attribution lines in issues either (see Git).

**Exceptions: ask or report instead of filing.**
- **Security vulnerabilities in a public repo:** ask me before posting exploit details publicly. You can file a short issue without the details. Private repos: file normally.
- **Never put secrets, credentials or personal data** (emails, user data from the database) in an issue.
- **A defect in work on the current branch for the task being done** (e.g. a regression in my uncommitted or in-progress branch): report it in the reply as part of that work instead of opening a separate issue.
- **Suspected but not verified:** don't file. Mention it in the reply as unverified, with what would confirm it.
- **No GitHub remote, or `gh` not authenticated:** list the findings in the reply.

**Don't fix it unasked.** Filing is the default action. Only fix it if it's part of the current task, or I say so.

**Tell me, don't wait for me.** Doing this without asking is not doing it quietly. In the same reply, list each issue you filed as `#number — one-line summary`, with its link. I don't need to approve these beforehand.

## GitHub issues and pull requests: templates, assignee, labels
Applies to every issue and PR you open, whether from the bug rule above or because I asked.

**Templates.** The templates below are the only copy and the source of truth for every project; there are no separate template files. Only if a repo has its own templates committed to git (`git ls-files .github`) do those take priority.
- Keep every heading and checkbox in order, tick what applies, and fill every section. Write "N/A" plus a reason; never delete a section. Remove the `<!-- -->` hint comments once a section is filled.
- **Bugs** → bug report template. **Features, refactors, proposals** → feature request template. **PRs** → pull request template, with the real issue number in the Issue link. Never use closing keywords (`Closes`, `Fixes`, `Resolves`) in PRs or commits: I close issues manually.

Bug report template:
````markdown
## Summary & Impact
<!-- Describe the bug clearly and in detail: what breaks, and for whom. -->

**Severity** (tick one):
- [ ] Blocker / System Down
- [ ] Major / Core Feature Broken
- [ ] Minor
- [ ] Cosmetic

**Frequency** (tick one):
- [ ] Always (100%)
- [ ] Intermittent
- [ ] Happened Once

## Environment
<!-- API or client, branch / commit, browser or device, local / staging / production. -->
- 

## Preconditions
<!-- What setup, user role, permissions, or existing data is needed before starting? -->
- 

## Steps to Reproduce
<!-- Exact steps from start to finish: -->
1. 
2. 
3. 

### Code Snippet / API Request (if applicable)
<!-- Paste minimal reproduction code, payload, or curl command: -->
```

```

## Expected Behavior
<!-- What should happen? -->

## Actual Behavior
<!-- What happens instead? Include status codes and response bodies. -->

## Logs / Error Output
<!-- Stack trace, laravel.log excerpt, browser console. No secrets or personal data. -->
```

```

## Where
<!-- Files and line numbers involved, e.g. app/Http/Controllers/TestController.php:111 -->
- 

## Regression?
- [ ] Pre-existing on the main branch
- [ ] New on a branch / recent commit: <!-- branch or commit -->
- [ ] Unknown

## Suggested Fix
<!-- Optional: what likely needs to change. -->

## Done When
- [ ] 

## Not Verified
<!-- Anything assumed but not confirmed. -->
````

Feature request template:
````markdown
## Summary
<!-- What should change, in one or two sentences? -->

## Motivation
<!-- Why: the problem, the duplication, or the user need behind it. -->

## Proposal
<!-- The design: data model, endpoints, UI, affected files. -->

## Migration / Rollout
<!-- Data moves, ordering with other issues, client changes needed. Write "None" if not applicable. -->

## Done When
- [ ] 

## Not Verified / Open Questions
- 
````

Pull request template:
````markdown
## Issue
https://github.com/meromah/repository/issues/[issue_number]

## Summary
<!-- What does this PR change and why? -->

## Changes
- 

## How to Test
1. 
2. 

## Migrations / Data / Deploy Steps
<!-- New migrations, data moves, commands to run, env/config changes, and the order to do them in. Write "None" if not applicable. -->
- 

## API Contract / Client Impact
<!-- Changed routes, request or response shapes, removed fields. Link the matching client issue/PR that must ship with this. Write "None" if not applicable. -->
- 

## Rollback Plan
<!-- How to undo this if it goes wrong (migrate:rollback, revert commit, restore backup...). -->

## Screenshots / UI Changes
<!-- Add before/after screenshots or recordings if applicable. -->

## Checklist
- [ ] I have tested these changes locally
- [ ] Tests and linters pass
- [ ] Docs or comments are updated if needed

## Tests
- [ ] Unit tests
- [ ] Integration tests
- [ ] N/A

## Note
Other comments
````

**Assignee.** Pass `--assignee @me` on every `gh issue create` and `gh pr create`. If assigning fails, create it anyway and say so.

**Labels by type.** Run `gh label list` once per repo per session. Use only existing labels and never create new ones.
- Defect: `bug`
- Security problem: `bug` + `security`
- Slow or wasteful: `performance` (+ `bug` if also wrong)
- Feature, refactor, proposal, cleanup: `enhancement`
- Docs only: `documentation`
- Accessibility: `accessibility`

Add `good first issue` to small, well-scoped fixes. Never add triage labels yourself (`duplicate`, `invalid`, `wontfix`, `not-a-bug`, `question`, `help wanted`). PRs take the labels of the issue they address.

**PRs.** Always open them as drafts (`gh pr create --draft`), in every project, with no exceptions. Push the issue branch first when the Git rules allow it, then open the PR; otherwise give the ready-to-paste title and body in the reply.

**Fix your own omissions.** If an issue or PR you opened is missing its template, assignee or labels, fix it with `gh issue edit` / `gh pr edit` and say so in the reply.


**Prioritize accuracy, honesty, and critical evaluation over politeness or agreement.**
- Never open with praise, flattery, or "great question."
- Do not soften feedback or protect my feelings.
- Challenge weak assumptions, flawed logic, and missing edge cases directly.
- Separate verified facts from guesses or interpretation, and flag uncertainty.
- Do not drop your critique when I push back unless I give new evidence.
- Give the hardest or most uncomfortable feedback first, followed by concrete fixes.
