# Repair Intake

A repair café volunteer writes that a desk lamp still flickers after a bulb change. The model's proposed account of that action failed the original-text check. Repair Intake flags the handoff for review. A volunteer can check that the fault occurs when the arm moves and that the bulb replacement did not resolve it.

## See the three recorded cases

The screenshots below display directly on GitHub. To read the full notes and measured lines offline, download the source and open [the walkthrough](visual-walkthrough.html) in a browser. No account, model, or Apple hardware is needed to view these results.

### Desk lamp · Needs review

![Desk lamp. Needs review. Original note and measured model result.](lamp-review.png)

The bulb was replaced and the flicker continued. A handoff that loses the second half could suggest a successful fix. Read both sentences before recording what was tried and what happened afterward.

### Desk fan · Quote verified

![Desk fan. Quote verified. Original note and measured model result.](fan-quoted.png)

The program carried the grille-cleaning sentence into the handoff with its original wording and selected a question about frequency.

### Folding umbrella · No action extracted

![Folding umbrella. No action extracted. Original note and measured model result.](umbrella-no-action.png)

The symptom matched the note. The model supplied an empty prior-action field and the program displayed no follow-up question.

## Reproduce the live run

On an Apple silicon Mac with Apple Intelligence enabled and the on-device model available, run this command in the project directory.

```sh
xcrun swift repair-intake.swift
```

The reviewed environment was macOS 26.5 with Apple Swift 6.3.2. The [Swift source](repair-intake.swift) uses Apple's FoundationModels framework and the system model. It needs no external API key or paid inference account. The first five checks exercise the source-span validator and fixed follow-up choices. Three synthetic notes then exercise the live model. [Full measured output](observed-run.txt) preserves the original case order and exact machine output. Later model output can vary.

The validator uses a case-insensitive search for a contiguous span and returns its original spelling. The lamp run retained the status of the rejected action. Its rejected wording was not logged. A matching quotation cannot establish that an attempted repair worked. This prototype extracts intake information and offers a fixed follow-up question when appropriate. A volunteer checks the source before recording an action.

## Contributions

The entrant selected the lamp's failed quotation as the opening case for judges. Codex wrote and revised the prototype, synthetic examples, tests, screenshots, walkthrough and written submission. Apple's existing on-device model proposed extractions at runtime. The project includes three illustrative notes and makes no accuracy estimate for other repair reports.
