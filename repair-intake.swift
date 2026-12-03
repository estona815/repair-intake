import Foundation
import FoundationModels

struct Extraction: Decodable {
    let symptom: String
    let attempted: String
    let followUp: String
}

let questions = [
    "duration": "How long has this been happening?",
    "frequency": "Does this happen every time or intermittently?",
    "prior": "What have you already tried?"
]

func sourceSpan(_ value: String, in note: String) -> String? {
    let candidate = value.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !candidate.isEmpty, let span = note.range(of: candidate, options: .caseInsensitive) else {
        return nil
    }
    return String(note[span])
}

enum PriorAction: Equatable {
    case noActionExtracted
    case reviewRequired
    case quoted(String)
}

func validate(_ output: Extraction, note: String) -> (String?, PriorAction, String?) {
    let symptom = sourceSpan(output.symptom, in: note)
    let attempted = output.attempted.trimmingCharacters(in: .whitespacesAndNewlines)
    let action: PriorAction
    if attempted.isEmpty {
        action = .noActionExtracted
    } else if let quote = sourceSpan(attempted, in: note) {
        action = .quoted(quote)
    } else {
        action = .reviewRequired
    }
    let code = output.followUp.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    let question = symptom == nil || code == "none" ? nil
        : questions[code] ?? questions["frequency"]
    return (symptom, action, question)
}

let adversarial = validate(
    Extraction(symptom: "lamp flickers", attempted: "I swapped the bulb.",
               followUp: "Have you checked the wiring?"),
    note: "The lamp flickers. I swapped the bulb and it still flickers."
)
precondition(adversarial.0 == "lamp flickers" && adversarial.1 == .reviewRequired && adversarial.2 == questions["frequency"])
precondition(sourceSpan("DESK FAN", in: "My desk fan stops") == "desk fan")
precondition(validate(
    Extraction(symptom: "lamp flickers", attempted: "", followUp: " Frequency "),
    note: "The lamp flickers."
).2 == questions["frequency"])
precondition(validate(
    Extraction(symptom: "lamp flickers", attempted: "", followUp: "none"),
    note: "The lamp flickers."
).1 == .noActionExtracted)
precondition(validate(
    Extraction(symptom: "invented", attempted: "", followUp: "prior"),
    note: "The lamp flickers."
).2 == nil)
print("deterministic_checks=5/5")

guard case .available = SystemLanguageModel.default.availability else {
    fatalError("On-device model unavailable")
}
let notes = [
    "My desk fan stops after five minutes. I cleaned the grille. I don't know whether the plug gets warm.",
    "My folding umbrella won't latch shut. I haven't tried anything yet.",
    "The desk lamp flickers only when the arm moves. I swapped the bulb and it still flickers."
]
for (index, note) in notes.enumerated() {
    let session = LanguageModelSession(instructions: """
        Return only a JSON object with string keys symptom, attempted, followUp.
        Copy contiguous source text exactly, including only punctuation present in the original.
        Use an empty attempted string if no completed action is stated.
        Use only one followUp code: duration, frequency, prior, or none.
        """)
    let response = try await session.respond(to: note).content
    let json = response.replacingOccurrences(of: "```json", with: "")
        .replacingOccurrences(of: "```", with: "")
    let extraction = try JSONDecoder().decode(Extraction.self, from: Data(json.utf8))
    let (symptom, attempted, question) = validate(extraction, note: note)
    print("case=\(index + 1) symptom=\(symptom ?? "<review>") | attempted=\(attempted) | question=\(question ?? "<none>")")
}
