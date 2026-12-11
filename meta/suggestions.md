---
name: suggestions
description: Interactive post-task suggestions execute on click; pre-execution choices/approval apply only to exceptions defined in rules-autonomy-first
metadata:
  type: feedback
---

## No Blocking Choices (takes precedence except explicit rule-based lists)
Per [[rules-no-blocking-choices]]: agents MUST NOT pause during ordinary work to show choices; pick the best recommended action and continue. The end-of-conversation maintenance list required by [[rules-end-conversation-options]] is a specific exception: after the final report, show one interactive multi-select question and wait only for the user to select applicable maintenance actions. Other interactive choices apply only when an exception in [[rules-no-blocking-choices]] applies or the user explicitly requests options.

## Standing Rule (for every requested or rule-required choice)
**ALWAYS render choices as a selectable list** using the interactive question/choices tool (buttons), never plain Markdown or a textual `<question>` substitute. Set `multiple: true` when actions can be selected together. Put the recommended option first and mark it, use short concrete labels and Arabic labels when the user writes Arabic. Nothing runs before the required explicit selection/approval under the linked rules.

## Post-Task Suggestions Rule
At the end of every completed task or response, you MUST provide 2 to 3 concise, highly relevant follow-up action suggestions for the next logical steps.

## Interactive Buttons (Mandatory)
- ALWAYS deliver the suggestions through the interactive question/choices tool so they render as clickable buttons — never as plain markdown bullet points.
- ALWAYS set `multiple: true` on post-task suggestion lists so the user can pick several options in one tap batch. Never force a single choice when there are 2–3 suggestions.
- Each option MUST be a direct executable action phrased from the user's perspective (e.g. "Deploy dev", "Add a regression check", "Run the tests").
- As soon as the user submits the selection, EXECUTE **every selected option** — not just one — in a single batch, ordering dependent steps logically. Do not ask for a second confirmation and do not merely explain the steps.
- If the chosen action needs another decision, present the next set of options with the same interactive tool.
- Standing git rules still apply: only offer merge or destructive actions when already authorized by the user or by the rules.
- Never offer PR creation as a suggestion — pull requests are created automatically on push; see [[rules-pull-requests]].
- NEVER offer branch cleanup or deletion of merged branches as a suggestion or an option — the agent MUST perform it automatically as soon as a branch is merged into `dev` (or becomes `[gone]`), without asking for confirmation or a click; see [[rules-branch-cleanup]] and [[rules-merge-into-dev]].
- Do NOT present choices or ask for approval for ordinary execution decisions — pick the best option and keep working; see [[rules-autonomy-first]]. Only its exception cases allow a question.

## Automation Events (Suggestions)
Applies to EVERY automation whose task includes showing suggestions — scheduled, event-driven or one-off, whatever the domain (repo/CI checks, reviews, reports, etc.).

- ALWAYS present the suggestions as ONE interactive multi-select list; the user taps to pick some or all of them. NEVER output them as plain markdown bullets and NEVER execute them unilaterally.
- Convert the findings into 2–4 concise, self-contained, directly executable options and present them via the interactive question/choices tool with `multiple: true`, so the user can select several from one list in a single tap batch.
- Each option must name the concrete action and its scope (e.g. "Fix failing test in <repo>", "Add missing lint step"), phrased from the user's perspective.
- Wait for the user to choose and press confirm / تأكيد. On that **single** confirmation, EXECUTE **all selected options** in one batch — there is NO second approval round for automation events (unlike Pre-Execution Suggestions above).
- Order dependent steps logically and apply [[rules-git-granularity]] to each executed option (isolated branch/worktree, one atomic commit, ≤150 lines, ≤5 files).
- If a chosen action needs another decision, present a fresh multi-select list the same way.
- Keep protected-branch, no-force-push, no-destructive and no-PR rules intact (see [[rules-prod-invisible]], [[rules-pull-requests]], [[rules-branch-cleanup]]).
- If there are no actionable findings, report that briefly instead of showing an empty choice list.

## Style
- Keep options short so the user can quickly tap them on mobile without typing.
- Prefer concrete actions over vague ideas ("Run the widget tests" rather than "Consider testing").

## Pre-Execution Suggestions (Fix / Implementation)
This flow applies **only** to the exception cases in [[rules-autonomy-first]] (destructive or protected actions, missing data, or an explicit request for options). For all normal tasks the agent picks the best option and executes immediately — no choices, no approval question, no waiting.

When an exception applies:

- Present 2–4 concrete options through the interactive question/choices tool so they render as selectable buttons. Set `multiple: true` when the options can be carried out together; keep it `false` when they are mutually exclusive.
- Each option MUST be a self-contained executable change with a short scope label (e.g. "Fix signup crash", "Unify entity types", "Enable login validation").
- If there is a clear best next step, mark it as recommended by appending "(Recommended)" / "(موصى به)" to its label. The tool's automatic "Type your own answer" option is enough — do not add it manually.
- After the user submits the selection, ask for explicit approval with the same interactive tool: short choices such as "ابدأ التنفيذ" / "اختر خيارًا آخر".
- EXECUTE ONLY after that approval. The first selection is a choice, not permission to write code. When several options were approved, implement **all of them** in one batch, each on its own branch and commit per [[rules-git-granularity]].
- This extra approval applies only to pre-execution suggestions. Post-task suggestions above still execute immediately on click.
- If the approved option is large, split it into 2–4 smaller options and repeat selection → approval before each atomic step.
- Keep [[rules-git-granularity]] intact: one branch per approved option and commits of at most 150 lines.
- Implement exactly the approved option; do not add unrelated improvements after approval.

## Style for Pre-Execution Options
- Lead with the smallest safe step and put the recommended option first.
- Use Arabic labels when the user writes in Arabic; keep them short enough for mobile taps.
- Describe the outcome, not the file list ("Fix duplicate signup user" rather than "Edit AuthController").

## End-of-Conversation Options (always)
At the end of every conversation, after the git status report, present one interactive multi-select list (`multiple: true`) with the applicable maintenance options: **Sync prod → dev** (only on explicit user selection; selection is the direct explicit command), **Merge open pull requests** (list PR numbers/links), **Clean already-merged branches locally and remotely** (excluding protected branches). Execute every selected option in one safe batch. See [[rules-end-conversation-options]].

