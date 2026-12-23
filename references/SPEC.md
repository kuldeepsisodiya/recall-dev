# Specification

## Status: master specification not received

The user's protocol refers to an attached "Recall master development prompt". It never arrived, and a search of this Mac found no copy. The requirements below come from the messages that did arrive: the planning protocol, the token rules, the user's choices and the approval adjustments (PLAN.md).

- Don't guess what the master specification says, and don't describe this file as complete.
- Spec gate from the approved plan: M0 can finish without it, M1 cannot start. Ask the user for it once at that point. If they say to go on without it, record that in PROGRESS.md and continue.

When it arrives, treat it as the complete product specification and preserve all its requirements: save the original unedited in the project's `docs/`, read it once, then add each new requirement here with the next free ID and milestone tags. List conflicts with the plan, ask about any that change scope or architecture, and replace this section with a pointer to the original.

## How to use

Tags show the milestone; `ALL` applies throughout. Don't read the whole file: `scripts/milestone.sh M2` prints one milestone's lines. Never reuse or renumber an ID.


## Product

- R001 [ALL] Native macOS voice tutor for engineering students, teaching from their own textbooks in English, Hindi and Hinglish, with interruption and page citations.
- R002 [ALL] Build an exceptional, production-quality native macOS educational application, not merely an attractive prototype.
- R003 [ALL] Never substitute mock functionality for real functionality.
- R004 [ALL] Avoid hardcoded or fabricated academic information.
- R005 [ALL] Direct download distribution, signed and notarized, outside the App Store. Voice is local first with optional cloud. (User choices.)
- R006 [ALL] Keep all AI providers, speech recognition engines and voice engines independently replaceable.
- R007 [ALL] Prefer native Apple technologies when they provide a reliable solution.

## First working version

- R008 [M1] Launch Recall.
- R009 [M2] Connect Claude Code or another compatible AI agent.
- R010 [M2] Select my reference textbook folder.
- R011 [M3] Ask a question through my microphone.
- R012 [M3] Receive a natural spoken explanation with textbook citations.
- R013 [M3] Interrupt and ask follow-up questions.
- R014 [M3] Answer a related question asked by Recall.
- R015 [ALL] After this vertical slice works reliably, progressively implement the remaining product specification.

## Milestone scope

- R016 [M0] Validate the AI provider integrations, audio pipeline and reference retrieval approach.
- R017 [M1] Create the native SwiftUI application, design system, onboarding, persistence and navigation.
- R018 [M2] Implement provider connections, reference folder selection, PDF indexing, retrieval and clickable citations.
- R019 [M3] Implement high-quality voice conversations, streaming responses, interruption handling and synchronized transcripts.
- R020 [M4] Implement contextual questions, adaptive teaching, knowledge checks, reverse teaching and the visual whiteboard.
- R021 [M5] Implement syllabus management, assignments, previous-year papers, examination preparation and viva mode.
- R022 [M6] Implement flashcards, spaced repetition, learning progress and personalized revision.
- R023 [M7] Complete accessibility, performance, security, UI/UX audits, testing and native distribution.
- R024 [ALL] For every milestone, define: Objectives. Required skills. Dependencies. Implementation tasks. Acceptance criteria. Test cases. Technical risks. Fallback strategies. Estimated complexity. Definition of done.

## Environment inspection

- R025 [M0] Inspect the Mac: macOS version and available SDKs. Xcode and Swift versions. Apple Silicon capabilities. Available RAM and storage. Installed development tools.
- R026 [M0] Installed AI agents and their supported integration methods. Existing authentication and provider availability. Available speech recognition and voice synthesis capabilities.

## Skills discovery

- R027 [ALL] Discover, evaluate and use the best relevant skills, plugins and MCP servers. Read the actual skill instructions before using them.
- R028 [ALL] Research additional trustworthy skills where necessary. Do not blindly install third-party tools.
- R029 [ALL] Keep a skill inventory: which skills will be used, why they are relevant and during which development phases. (PLAN.md, Skills.)
- R030 [M1] Skill areas: Apple Human Interface Guidelines. Native macOS application development. Swift and SwiftUI. Liquid Glass. AppKit. Swift concurrency. UI/UX design.
- R031 [M0,M3] Skill areas: Apple Foundation Models. Audio engineering and DSP. Speech recognition and synthesis. AI agent integration.
- R032 [M2] Skill areas: RAG and document intelligence.
- R033 [M7] Skill areas: Accessibility. Performance optimization. Security and privacy. Xcode builds and automated testing. macOS application packaging.

## Technical feasibility

- R034 [M0] Investigate Claude Code, Codex, Gemini CLI and OpenCode integration. Supported authentication reuse. Streaming and cancellation capabilities.
- R035 [M0] Investigate Local AI inference through Ollama, MLX and Apple Foundation Models.
- R036 [M0] Investigate High-quality English, Hindi and Hinglish voice synthesis. Real-time voice interruption. AirPods and Bluetooth audio quality.
- R037 [M0,M2] Investigate Reference folder access and persistent permissions. PDF extraction, OCR and semantic retrieval. Accurate page-level citations.
- R038 [M4] Investigate Interactive whiteboard rendering. Adaptive questioning and academic memory.
- R039 [M5] Investigate Assignment management and document export.
- R040 [ALL] Compare alternatives based on actual documentation, compatibility, quality, latency, memory usage, licensing and cost. Do not make architectural decisions based solely on assumptions.

## Audio (highest priority)

- R041 [M0,M3] Recall's voice experience must be exceptional.
- R042 [M0,M3] Compare suitable speech-to-text and text-to-speech technologies, including native Apple frameworks and lightweight local models.
- R043 [M0,M3] Evaluate: Voice naturalness. Hindi and Hinglish pronunciation. Technical vocabulary pronunciation. Time to first audible response. Streaming support. Interruption latency.
- R044 [M0,M3] Evaluate: Echo cancellation. Bluetooth compatibility. CPU and memory consumption. Offline availability. Model download sizes. Licensing and recurring costs.
- R045 [M0,M3] Recommend a primary audio pipeline and fallback alternatives. Do not commit to an audio engine until its suitability has been evaluated.
- R046 [M0] Plan a small audio proof of concept as the first implementation milestone after approval.

## Product design

- R047 [M1] Design the complete Recall user experience before implementation. Create wireframes or design specifications for all major screens.
- R048 [M1] Prepare: Application information architecture. Navigation hierarchy. Onboarding flow. Design system. Typography and spacing system. Light and dark appearance. Liquid Glass usage guidelines. App icon direction. Window layouts.
- R049 [M1,M3] Prepare: Voice tutor interface.
- R050 [M1,M2] Prepare: Reference library interface. Settings and provider management.
- R051 [M4] Prepare: Interactive whiteboard. Question and answer experience.
- R052 [M5] Prepare: Assignment workspace. Examination preparation interface.
- R053 [ALL] Use Apple-native design patterns rather than generic web dashboard layouts.

## System architecture

- R054 [ALL] Design a modular architecture with clearly defined responsibilities. Define module boundaries, dependencies, data flow, interfaces, database schemas and error-handling strategies.
- R055 [M1] Modules: Application shell. Academic profile. Local persistence. Privacy and permissions.
- R056 [M2] Modules: Universal AI provider router. Reference library. Document indexing. Retrieval and citation engine.
- R057 [M3] Modules: Audio engine. Voice conversation state machine. Tutor orchestration.
- R058 [M4] Modules: Interactive questioning. Adaptive learning. Whiteboard renderer.
- R059 [M5] Modules: University and syllabus engine. Assignment management. Examination intelligence.
- R060 [M6] Modules: Flashcards and spaced repetition. Academic memory.
- R061 [ALL] Module: Testing and diagnostics.

## Academic intelligence

- R062 [M1,M5] Support RGPV, autonomous colleges such as PIEMR and custom institutions.
- R063 [M5] Import and understand actual university syllabuses. Organize subjects, units and topics.
- R064 [M5] Understand examination patterns. Analyze previous-year papers. Generate marks-based answers.
- R065 [M2] Use preferred reference textbooks.
- R066 [M5] Manage assignments.
- R067 [M5] Conduct voice-based viva examinations.
- R068 [M4] Ask relevant questions during lessons. Evaluate student understanding. Identify misconceptions. Adapt teaching difficulty.
- R069 [M6] Remember weak topics. Schedule future revision.

## Security and privacy

- R070 [ALL] Prepare a threat model and design safeguards before implementing provider integrations. (SECURITY.md)
- R071 [M0,M2] Threats: CLI agent permissions. Unauthorized filesystem access. Document prompt injection. External AI provider data transmission. Credential storage. Untrusted document parsing.
- R072 [M3] Threats: Microphone permissions. Session recordings.
- R073 [M1] Threats: Local database security.
- R074 [M4] Threats: AI-generated structured content.
- R075 [M0,M7] Verify provider permissions, isolation and distribution policies.

## Working rules

- R076 [ALL] Do not start implementing the application immediately: plan and research first, then proceed once the plan is reviewed and approved. (Done: the plan is approved.)
- R077 [ALL] Planning approval gate (done): present Recommended technology stack. Proposed architecture. Skills selected. Audio engine recommendation. AI integration feasibility. Design direction. Development milestones. Estimated resource requirements. Major technical risks. Features requiring further validation. First working application milestone.
- R078 [ALL] Follow the approved architecture. Begin with technical validation and the smallest functional application.
- R079 [ALL] Use relevant skills during each implementation phase.
- R080 [ALL] Build and launch the actual application regularly. Test each feature before marking it complete.
- R081 [ALL] Maintain Git commits at stable milestones. Update PROGRESS.md continuously, at meaningful checkpoints rather than after every minor edit.
- R082 [ALL] Document architectural changes and their reasons.
- R083 [ALL] Avoid repeatedly requesting approval for ordinary development decisions.
- R084 [ALL] No large model installs, purchased services, publishing or destructive system changes without asking.

## Token and context rules

- R085 [ALL] Read the master specification once and maintain a concise SPEC.md as the source of truth. Resume from PROGRESS.md instead of reanalyzing the entire project.
- R086 [ALL] Read only files relevant to the current task. Use targeted searches with rg, find and symbol-based navigation. Avoid rereading unchanged files. Exclude build artifacts, dependencies, generated files and large logs from context.
- R087 [ALL] Research unresolved technical decisions only. Load only the skills required for the current task. Summarize completed milestones before context compaction.
- R088 [ALL] Implement one functional milestone at a time. Prefer targeted edits over rewriting complete files. Reuse existing components and native Apple frameworks. Avoid unnecessary abstractions and overengineering.
- R089 [ALL] Use subagents only for genuinely independent tasks with clear, limited scope, returning concise findings. Avoid duplicate research across agents.
- R090 [ALL] Run targeted tests during development and full test suites at milestone boundaries. Filter build output to relevant warnings and errors. Fix root causes instead of repeatedly attempting speculative changes.
- R091 [ALL] Keep responses concise and technical: completed work, important decisions, test results, blockers and next steps. Ask questions only when a decision materially affects the product.
- R092 [ALL] PROGRESS.md holds: Current milestone. Completed tasks. Remaining tasks. Important architectural decisions. Known bugs and blockers. Build and test status. Exact next action.
- R093 [ALL] Priority order: Correctness, functional implementation, user experience and audio quality, performance and security, token efficiency. Do not sacrifice essential functionality, audio quality, security or testing merely to save tokens.

## Conflicts already settled

Later user messages win.

| Earlier | Now |
|---|---|
| 17 separate planning documents (PRODUCT_SPEC, ENVIRONMENT_AUDIT, SKILLS_INVENTORY, TECHNICAL_RESEARCH, ARCHITECTURE, DESIGN_SYSTEM, UX_FLOWS, AUDIO_ENGINE_PLAN, AI_PROVIDER_PLAN, REFERENCE_ENGINE_PLAN, ACADEMIC_ENGINE_PLAN, DATABASE_SCHEMA, SECURITY_PLAN, DEVELOPMENT_ROADMAP, TESTING_STRATEGY, RISK_REGISTER, PROGRESS) | The six references here plus the project's PROGRESS.md |
| Parallel subagents where beneficial | Only for genuinely independent work |
| Book and sound-wave icon | Original R-inspired branding |
| Target macOS 27 | macOS 26 and later, with availability checks |
| VoxCPM2 as leading voice | Lightweight voices benchmarked first |
