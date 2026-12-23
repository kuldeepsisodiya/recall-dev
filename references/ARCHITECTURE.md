# Architecture

Approved plan sections, word for word, then what the code does today.
Overrides: deployment target is macOS 26 with availability checks; lightweight voices were benchmarked before VoxCPM2 (see AUDIO.md).

## Recommended stack

| Area | Primary | Fallback |
|---|---|---|
| UI | SwiftUI, with AppKit for `PDFView` and window details | |
| Speech to text | `SpeechAnalyzer` + `SpeechTranscriber`, with syllabus terms as contextual strings | Whisper large-v3-turbo |
| Speech output | **Chosen by the M0 listening test.** VoxCPM2 4-bit is the leading candidate | Kokoro-82M, then the Apple system voice; optional cloud voice |
| Main tutor | Claude Code or Codex, chosen by you | OpenCode, API key, Ollama |
| Small tasks | Apple Foundation Models (English) | Main provider |
| Storage and search | SQLite through GRDB, with FTS5 | |
| Embeddings | Apple `NLContextualEmbedding` if it passes M0 | Small multilingual model |
| PDF and OCR | PDFKit text, Vision `RecognizeDocumentsRequest` for scans | |
| Whiteboard | Validated scene data drawn in SwiftUI `Canvas` | Text explanation |

SQLite is preferred over SwiftData because retrieval needs full-text search and explicit migrations.

## AI providers

One `TutorProvider` interface: capabilities, health, start turn, stream events, cancel.

| Provider | Integration | Status |
|---|---|---|
| Claude Code | Long-lived `claude -p` with stream-json input and output, all tools and MCP off | Feasible. Interrupt method to be proven in M0; ending the process is the fallback |
| Codex | `codex app-server`, read-only sandbox, `turn/interrupt` | Feasible |
| OpenCode | `opencode serve` on localhost with a password | Feasible, after the first two |
| Gemini | API key | Google's terms bar third-party software from using the Gemini CLI's login |
| Ollama | Local HTTP API | Feasible, quality limited by 16 GB |

**Sign-in rule:** Recall launches your unmodified agent and never reads, stores or offers its login. Anthropic bars third-party apps from offering Claude.ai login or routing requests through users' plan credentials, and doesn't directly address an app launching your own installed CLI. OpenAI's page also appears to restrict app-server sign-in for commercial products. This looks reasonable for personal use. **Before distributing Recall, confirm both policies or require API keys.**

## Architecture

One app target plus a local Swift package. Features depend on services through protocols; services never depend on UI.

| Module | Responsibilities |
|---|---|
| `RecallApp` | Shell, navigation, onboarding, settings, permissions |
| `RecallUI` | Design tokens, shared components, whiteboard renderer |
| `RecallCore` | Domain types, errors, tutor orchestration, questioning, adaptation |
| `RecallAudio` | Capture, transcription, voice, conversation state machine |
| `RecallProviders` | Router, CLI adapters, API adapters, Keychain |
| `RecallLibrary` | Folder access, indexing, retrieval, citations |
| `RecallAcademic` | Profile, syllabus, papers, exams, assignments, flashcards, memory |
| `RecallStore` | SQLite schema, migrations, encrypted export |

Start with plain observable models. Only the voice conversation gets an explicit state machine.

**Main tables:** institution, subject, unit, topic, document, page, chunk, embedding, session, turn, citation, question, attempt, misconception, topic_mastery, card, review, assignment, past_paper, paper_question. Syllabus and exam rows carry their source document, page and a confirmed flag.

**Errors:** typed per module and shown with a next step. Losing the provider, network, mic or voice falls back to text and never loses the session.

## Retrieval and citations

- Extract page by page, keeping both the PDF page index and the printed page number. Run OCR only on pages without usable text.
- Combine keyword and vector search. Recall sends only the selected excerpts, so agents never need file access.
- The model cites excerpt IDs, never page numbers. Recall checks each ID and turns it into a link that opens the PDF at the highlighted passage. Unknown IDs are removed.
- If the books don't cover something, the tutor says so and labels general knowledge.

## Academic engine

- Import a syllabus from PDF or image, extract subjects, units and topics, then **have the student confirm it**. No bundled or guessed RGPV or PIEMR data.
- Exam patterns and marks come from imported papers and schemes. Topic frequency is shown with the papers behind it, never as a prediction.
- Marks-based answers follow a confirmed marking template: length, diagram, derivation, citations.
- Each lesson turn may add one relevant question. Answers are graded against cited passages, with misconceptions stored per topic.
- Mastery and FSRS scheduling drive difficulty and revision. Viva mode reuses the voice engine with an examiner persona.
- Assignments export to PDF and DOCX.

## Decisions since approval

- `RecallKit/Package.swift` and `App/` are the source of truth for what exists; check them before assuming a planned module is there. `RecallLive` (conversation loop), `RecallVoices` and `CRecallONNX` (Supertonic voice) and `recall-lab` (M0 command-line checks) were added after the plan.
- Seams that keep engines replaceable: `TutorProvider` and `TutorSession` in `RecallCore`, `TranscriptionEngine` and `VoiceEngine` in `RecallAudio`. Add an engine behind these; don't branch on engine names elsewhere.
- Claude Code is the default voice tutor because it was faster than Codex in M0 (figures in AUDIO.md).
- Search is keyword only for now: SQLite FTS5 with reranking. Add embeddings only if the M0 retrieval target fails.
- ONNX Runtime is pinned to 1.22.0, fetched and checksum-verified by `scripts/fetch-onnxruntime.sh`. See SECURITY.md before upgrading.
