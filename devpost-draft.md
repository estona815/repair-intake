## A lamp that still flickers

A volunteer writes, “The desk lamp flickers only when the arm moves. I swapped the bulb and it still flickers.” Repair Intake preserves the symptom, but the on-device model’s proposed prior-action quotation does not match a continuous span in the original note. The program flags it for a person to review. The exact measured line is:

```text
case=3 symptom=The desk lamp flickers only when the arm moves. | attempted=reviewRequired | question=<none>
```

The bulb was changed and the fault persisted. Losing the outcome could make an unsuccessful fix sound successful. The reviewer can check the trigger, the action and its outcome against the two original sentences. The rejected model wording was not recorded.

## What the prototype does

Repair café volunteers turn free-text fault reports into short handoffs. A Swift program asks Apple’s on-device FoundationModels language model for a symptom quote, an attempted-action quote and a follow-up category. The validator searches for a contiguous source span without case sensitivity and returns the original text when it finds one. Follow-up questions are selected from a fixed list. The prototype supplies intake information for a volunteer to check.

## How to try it

The repository README shows all three case screenshots in judging order. The HTML walkthrough works offline in an ordinary browser. In the desk fan case, the model correctly extracts “I cleaned the grille.” and the program displays a question about frequency. For the folding umbrella, the model extracts no prior action and the program displays no follow-up question. The screenshots and walkthrough show recorded results from synthetic inputs.

## Testing and limitations

Five deterministic checks passed and the three cases were run on macOS 26.5 with Apple Swift 6.3.2. The raw output and Swift source are included. Live inference requires a compatible Apple silicon Mac with Apple Intelligence and the system model available. It needs no paid account or external API key. Three cases illustrate behavior. The model can miss an action and source matching does not verify whether a repair succeeded.

## Team, sources and AI use

This is a solo entry. The entrant selected the lamp’s failed quotation as the opening case for judges. Codex wrote and revised the Swift prototype, tests, synthetic notes, walkthrough, screenshots and submission text. Apple’s FoundationModels framework and system model are pre-existing components. The model proposed the text extractions at runtime. The source validator, measured run and judging materials were prepared for this event.
