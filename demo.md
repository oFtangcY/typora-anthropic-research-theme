# The Unit of Adoption

AI arrives as a tool, but it changes the shape of a workflow. The design question is not what the model can do in isolation. It is where a person still owns the result.

## The tool is not the unit

### what

Most adoption plans begin with a tool: a license, a pilot, a prompt library. That framing is convenient because it is easy to count. It is also misleading. A tool becomes useful only when it lands inside a repeatable unit of work[^1]—a workflow with an owner, inputs, a finish line, and some way to tell whether the result is good.

The first question in a pilot is usually “What can this model do?” The more useful question is “What can a person now own end to end?” A model that drafts a contract clause is interesting. A workflow in which a lawyer can review, revise, approve, and explain that clause is a change in the organization of work.

That distinction is easy to miss because the interface looks the same either way. A chat window can answer a question or absorb a task. The difference is not in the window. It is in the handoffs around it: who supplies context, who checks the output, who handles the exception, and who signs their name.

> The meaningful question is not “What can the model do?” but “What can a person now own end to end?”

Teams that ask the second question tend to discover something unglamorous. The model is rarely the bottleneck. The surrounding workflow is. A draft arrives faster than anyone can review it; a summary is accurate but arrives without the context needed to act; an agent completes a task that no one has authority to approve.

## Three ways work changes

The change is often described as automation, but automation is only one pattern. In practice, teams describe three different arrangements, and the differences matter more than the labels.

1. **Assistance.** The model suggests, drafts, or summarizes. A person selects, corrects, and decides. The workflow is essentially unchanged, but some steps become cheaper.
2. **Delegation.** The model executes a bounded task. A person specifies the task and checks the result. The workflow gains a new handoff, and the quality of that handoff becomes the constraint.
3. **Ownership.** The model runs a larger portion of the workflow. A person sets the standard and handles exceptions. The workflow is redesigned around what the model can now carry.

The third pattern is the one that changes org charts. It asks a person to give up some intermediate steps in exchange for responsibility over the whole. That is a different bargain from saving time on a task. It changes what the job is for.

| Pattern | What the model does | What the person owns |
| :--- | :--- | :--- |
| Assistance | Suggests, drafts, summarizes | Selection, correction, judgment |
| Delegation | Executes a bounded task | Specification, review, exception |
| Ownership | Runs the workflow | Standard, escalation, sign-off |

The table is not a maturity ladder. Assistance is the right choice for a high-stakes judgment; ownership is the right choice for a well-understood process with a clear finish line. The mistake is to adopt the language of one pattern while designing the work of another.

## The seam is the work

When a task speeds up, the constraint moves. A team that once waited for a first draft now waits for review. A team that once waited for data now waits for someone to decide what the data means. The new bottleneck is the seam between the accelerated part and the part that still depends on a person.

This is why tool-centric adoption so often stalls at the pilot stage. The tool performs well in the demo, then meets a workflow that was never designed for its output. The draft is longer than the reviewer expected. The summary omits the caveat that made the decision safe. The agent’s work is correct but arrives in a system that cannot accept it.

Three design moves make the seam visible:

- **Name the handoff.** Every workflow has at least one place where work changes hands. Say who receives it, in what form, and what “done” means at that point.
- **Make the exception path explicit.** The model will be uncertain. Decide in advance who handles the uncertain case, and make flagging an expected outcome rather than a failure.
- **Keep a human finish line.** Someone must be able to explain why the result was accepted. If no person can do that, the workflow is not ready for autonomy.

![A horizontal bar chart titled “Where adoption stalls,” showing review capacity, context access, role clarity, tool sprawl, and measurement as bottlenecks.](assets/figure-adoption.png)

**Figure 1:** Where adoption stalls. A stylized view of what becomes scarce after a tool is introduced. The values are illustrative; the point is the shape of the constraint, not the precise number.

A useful artifact at this stage is a short workflow contract. It does not need to be legalistic. It needs to say what the model may decide, what it must flag, and what a person must still own. Writing it down turns a vague aspiration into a design that can be reviewed.

```yaml
workflow: contract-review
model:
  role: first-pass
  may: [draft, cite, flag]
human:
  owns: [risk, tone, final-sign-off]
checks:
  - every clause cites a source
  - uncertain terms are flagged, not guessed
```

The point of a contract like this is not to constrain the model for its own sake. It is to make the human part of the workflow explicit enough to staff, measure, and improve. The code-like form is a reminder that a workflow is a system with interfaces, not a pile of individual prompts.

## What to measure

The usual metrics—time saved, tickets closed, drafts produced—are not wrong. They are early. They measure the part of the work that was easiest to instrument. The more interesting measures sit downstream: how often a handoff needs rework, how long an exception takes to resolve, and whether a person can explain why a result was accepted.

[Anthropic’s interviews with 66 teams](https://www.anthropic.com/research/working-with-ai) found a similar pattern. The highest-value uses often involved reorganizing work rather than automating a single task: broadening a role, redeploying attention toward a bottleneck, or building enough infrastructure for nondevelopers to own a workflow. The value came from the new arrangement, not from the model alone.

That has a practical consequence. A workflow that cannot describe its own finish line is not ready to be delegated. It may still benefit from assistance. But calling it autonomous only hides the place where a person is quietly doing the real work.

### A short test

Before scaling a workflow, ask three questions:

1. Who owns the finished result?
2. What does the model never decide alone?
3. How would we notice a quiet failure?

If the answers are vague, the workflow is ready for assistance, not ownership. That is not a failure. It is a design decision, and it is reversible. The dangerous version is the workflow that claims autonomy while depending on an unacknowledged reviewer at the end.

The quiet reorganization is already happening in teams that have stopped asking which tool to buy. They are asking what a person should own, what a model should carry, and where the two must meet. The answers will differ by industry and by task. The questions are becoming the same.

*This is a demonstration document for the Anthropic Research Typora theme. The essay is original; the chart is illustrative and is included to show figure, caption, and full-measure layout.*

[^1]: I use *workflow* here to mean a repeatable unit of work with an owner, defined inputs, a finish line, and a way to judge the result. It is deliberately narrower than “process” and broader than “task.”