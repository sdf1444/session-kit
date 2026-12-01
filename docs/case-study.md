# SessionKit product and architecture case study

## User problem

People may arrive at therapy unsure what they wanted to discuss or have difficulty remembering themes between appointments. SessionKit is a bounded preparation tool: capture an optional check-in, organize topics, review an agenda, and decide whether to print or share it.

## Key decisions

- Kept the MVP server-rendered and Rails-native.
- Used no AI or external content-processing service.
- Scoped every record read and mutation through `current_user.check_ins`.
- Used foreign keys and database check constraints for ownership and important limits.
- Filtered private note, prompt, and agenda parameters from logs.
- Made every check-in field optional.
- Kept print/export as a user-controlled browser action.

## Deliberate exclusions

Clinician portals, messaging, AI summaries, diagnosis, treatment plans, crisis handling, medical-record integrations, and outcome claims are out of scope. They would broaden privacy and safety obligations without validating the core preparation flow.

## Validation plan

Use synthetic data for usability sessions. Ask participants to create a check-in, add and reorder topics, edit the agenda, and decide whether to print it. Record completion, hesitation, confusion, and privacy expectations. This is usability evidence, not evidence of clinical benefit. See the [informal usability session guide](usability-session-guide.md).

## Results

No participant research has yet been conducted. The repository should not claim usability or clinical evidence until sessions are completed and summarized honestly.

## Accessibility smoke checks

Browser checks confirmed that keyboard Tab navigation reaches the skip link and login email field with a visible 3px focus outline. At a 390px viewport, the check-in list and detail screen had no horizontal overflow. These are smoke checks, not a WCAG 2.2 AA conformance claim; screen-reader testing, zoom/reflow review, and broader assistive-technology checks remain to be done.

## Next iteration

Prioritize the shortest observed usability problem, then add account data export or appointment reminders only if participant evidence shows clear value. Avoid analytics that capture note contents.
