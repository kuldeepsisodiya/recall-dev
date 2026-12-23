# Plan

The approved plan, word for word, after the user's adjustments. Where they differ, the adjustments win.
Contents: Adjustments, Context, Approval, Environment, Milestones, M0 targets, Skills, Top risks, Verification, Next action, Sources.
Stack, audio, design and security sections live in the sibling references.

## Approval adjustments

The user approved the plan with these changes:

- Begin implementation with M0 immediately.
- Preserve every requirement from the original Recall master specification.
- Prioritize an early runnable native SwiftUI application with a premium Apple Liquid Glass interface.
- Evaluate macOS 26+ compatibility with appropriate availability checks.
- Benchmark lightweight voice engines before downloading larger models.
- Prioritize natural English, Hindi and Hinglish conversations.
- Retain the original R-inspired Recall branding.
- Keep all AI providers, speech recognition engines and voice engines independently replaceable.
- Verify provider permissions, isolation and distribution policies.
- Use existing Apple skills and load only the skills relevant to each milestone.
- Maintain minimal documentation and token-efficient context management.
- Do not repeatedly ask for approval for ordinary implementation decisions.
- Ask before paid services, additional large downloads, destructive operations or publishing.
- Build, launch and test after every major milestone.
- Keep Git commits and PROGRESS.md updated.
- Do not implement fake functionality or placeholder AI responses.

Continue sequentially from M0 through M7, resolving technical blockers as they arise.
Use concise progress reports containing only completed work, test results, blockers and next actions.
Do not spend additional time rewriting the approved plan.

## Context

Recall is a native macOS voice tutor for engineering students (RGPV, PIEMR and custom institutions). It teaches from the student's own textbooks, speaks English, Hindi and Hinglish, can be interrupted, and cites pages. `~/Downloads/Recall` is empty, so this is a new build.

Decisions already made: direct download (not the App Store), voice is local first with optional cloud, and compact documentation instead of the original 17 files.

**Open input: the master development prompt has not been received.** This plan is based on the pasted protocol only.

## What approval covers

1. **Spec gate.** Put the master prompt in `~/Downloads/Recall/`. I read it once, write `SPEC.md` with every requirement numbered and mapped to a milestone, and list conflicts with this plan. If something changes the architecture or scope, I stop and ask. M0 can run meanwhile; M1 cannot start without the spec.
2. **Documents:** `SPEC.md`, `PLAN.md`, `ARCHITECTURE.md` (includes schema, threat model, design rules), `PROGRESS.md`, `CLAUDE.md`.
3. **M0 to M7**, one at a time, with a local Git repo and commits at stable points.
4. **Downloads in M0:** Apple speech assets, one voice model of about 2.1 GB, a Kokoro fallback of about 170 MB, and an embedding model only if Apple's fails. No purchases.

I will still ask before any paid service, further large download, publishing, or sending your documents to a provider you haven't connected.

## Environment

| Item | Found | Effect |
|---|---|---|
| Mac | M3, 10-core GPU, 16 GB RAM, 115 GB free | Don't run a large voice model and a large local LLM together |
| System | macOS 27.3, Xcode 27.2, Swift 6.4.2 | Target macOS 27, Swift 6 strict concurrency |
| Agents | Claude Code 2.1.356, Codex 0.172.0, OpenCode 2.4.1 | All three can stream |
| Ollama | Installed, not running, models unknown | Optional offline provider |
| Gemini CLI, MLX tools | Not installed | Gemini by API key only |
| Apple on-device model | Available, 8,192-token context, **Hindi not listed** | Small structured jobs, not the main tutor |
| Apple `SpeechTranscriber` | Available, lists `en_IN`, `hi_IN`, `mul_IN` | Leading speech-to-text option |

Not checked: agent sign-in state, installed system voices, code-signing identity.

## Milestones

Every milestone is done when its acceptance checks pass on this Mac, tests are green, the app launches, `PROGRESS.md` is current and the work is committed.

| Milestone | Depends on | Build | Acceptance | Main risk → fallback | Size |
|---|---|---|---|---|---|
| **M0 Validation** | Approval | Small command-line and audio test tools | Targets below | Voice quality → next candidate or cloud | M |
| **M1 Foundation** | M0, spec | App, design system, onboarding, database, navigation | Relaunch keeps profile; light, dark and keyboard use work | Project setup → simplify modules | M |
| **M2 Grounded AI** | M1 | Providers, folder access, indexing, retrieval, citations | Typed question gives an answer whose links open the right page | Poor scans → OCR review view | L |
| **M3 Recall Live** | M2 | Full voice loop with synced transcript | Your seven-step scenario passes 10 times in a row | Device changes → push-to-talk, text | L |
| **M4 Interactive learning** | M3 | Questions, adaptation, reverse teaching, whiteboard | Wrong answers change the next explanation; invalid scenes fail safely | Weak grading → show uncertainty | L |
| **M5 Academic workspace** | M2, M3 for viva | Syllabus, assignments, papers, exam prep, viva | Real syllabus imported and confirmed; DOCX and PDF open correctly | Messy papers → manual correction | L |
| **M6 Memory** | M4, M5 | Flashcards, scheduling, progress | Due dates match FSRS reference cases; weak topics resurface | Noisy mastery → student override | M |
| **M7 Polish** | All | Accessibility, performance, security audit, signing | VoiceOver path works, no serious findings, notarized build opens on a clean account | No developer account → local build only | M |

**First working version:** the end of M3, covering launch, connect an agent, choose the book folder, ask by voice, hear a cited answer, interrupt, and answer Recall's question. A basic follow-up question is pulled forward from M4 for this.

### M0 targets

These are proposed targets, not measured results.

| Test | Pass |
|---|---|
| Voice blind test: 30 sentences (English, Hindi, Hinglish, technical) | You rate it 4/5 or better on average, no language below 3.5 |
| Voice speed | First audio under 500 ms, generation faster than playback |
| Transcription: 40 recorded phrases in your voice | At least 90% of technical terms correct; compare `mul_IN`, `hi_IN`, `en_IN`, Whisper |
| Interruption | Ducks within 150 ms, silent within 300 ms, no self-interruption in 10 minutes on speakers |
| Bluetooth | AirPods stay in high-quality mode; connect and disconnect recover |
| End of question to first audio | Median under 2.5 s with Claude or Codex |
| Agent isolation | Attempts to read a planted file or run a command fail |
| Retrieval: 30 questions on your books | Right page in top 5 for 90%, no invented citations |
| Memory | Full voice loop under 6 GB |

I need about 20 minutes of your time for the recordings and listening test, plus a textbook folder you choose.

## Skills

Load only what the current milestone needs.

| Milestone | Skills |
|---|---|
| M0 | `speech-recognition`, `apple-on-device-ai`, `swift-concurrency`, `earshot` tools for measuring audio, `claude-api` |
| M1 | `swift-architecture`, `swiftui-patterns`, `swiftui-navigation`, `apple-hig-design`, `swiftui-liquid-glass` |
| M2 | `pdfkit`, `vision-framework`, `natural-language`, `swift-security` |
| M3 | M0 audio skills, `swiftui-performance` |
| M4–M6 | `swiftui-animation`, `swift-charts`, `docx`, `pdf` |
| M7 | `ios-accessibility` (SwiftUI parts), `debugging-instruments`, `apple-skills:guide-macos-spm-packaging`, `security-review` |
| All | `swift-testing`, `swiftlint`, `systematic-debugging` |

Read so far: `speech-recognition`, `apple-on-device-ai`, and part of `swift-architecture`. The rest were chosen from their descriptions and will be read before use. No installed skill covers macOS voice processing, Bluetooth routing or retrieval quality, so those rely on Apple's documentation and M0 measurements. No new skills are needed.

## Top risks

1. **Hinglish voice quality** is unproven locally. M0 decides before anything is built on it.
2. **Provider terms** may block plan-based sign-in in a distributed app. API keys stay supported from M2.
3. **Response delay** from CLI agents. Keep processes warm and speak sentence by sentence.
4. **Echo and Bluetooth behaviour** vary by device. Push-to-talk is always available.
5. **16 GB memory.** Load models on demand; no local LLM alongside the large voice model by default.
6. **Missing master spec** could change scope. Handled by the spec gate.

**Costs:** none required for M0–M6 beyond your existing AI plans or usage. A paid Apple Developer membership is needed for notarization in M7.

## Verification

- **Unit tests:** state machine, sentence splitter, citation checks, provider event parsing, migrations, scheduling.
- **Recorded fixtures:** provider streams and audio clips, so most tests run without network or cost.
- **Integration:** real Claude and Codex turns with cancel, real PDFs, planted prompt-injection document.
- **End to end:** build and launch the app with `xcodebuild`, run the seven-step scenario by hand with you at M3, and repeat it at each later milestone.
- **Performance:** Instruments for memory, audio dropouts and launch time at M3 and M7.

## Next action after approval

Create the Git repo and the five documents, take in the master spec, then build the M0 voice and transcription test.

## Sources

[Claude Code legal](https://code.claude.com/docs/en/legal-and-compliance) · [Claude plan usage](https://support.claude.com/en/articles/15036540-use-the-claude-agent-sdk-with-your-plan) · [Codex app-server](https://developers.openai.com/codex/app-server) · [OpenCode server](https://opencode.ai/docs/server/) · [Gemini CLI terms](https://geminicli.com/docs/tos-privacy) · [VoxCPM2](https://huggingface.co/openbmb/VoxCPM2) · [localvoice](https://github.com/altaf7740/localvoice) · [Kokoro](https://huggingface.co/hexgrad/Kokoro-82M) · [speech-swift](https://github.com/soniqo/speech-swift) · [Voice processing device mismatch](https://developer.apple.com/forums/thread/810129)

Speech languages, model context size and CLI options were read directly from this Mac.
