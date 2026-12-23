# Design

## Branding override

The user's approval says: retain the original R-inspired Recall branding. This replaces the plan's book-and-sound-wave icon direction below.
The branding details were expected in the master specification, which was never received (see SPEC.md). Ask the user for them before drawing the icon or logo; don't invent a brand and call it the original.
The approval also asks for an early runnable native SwiftUI app with a premium Liquid Glass interface.

## Design

- **Navigation:** sidebar with Today, Live, Library, Syllabus, Assignments, Exam Prep, Revision. Settings in the standard Settings window.
- **Onboarding:** welcome, institution and semester, connect AI, choose book folder, microphone and voice test, first question. Every step except AI can be skipped.
- **Style:** system font and semantic colours, 8 pt spacing, one accent, light and dark. Liquid Glass only on toolbars, the sidebar and floating voice controls, never behind reading content.
- **Icon direction:** an open book whose pages form a sound wave, layered for light, dark and tinted versions.

```
Live
┌─────────┬──────────────────────────┬───────────────────┐
│ Sidebar │ Transcript or whiteboard │ Source page (PDF) │
│         │ current sentence marked  │ cited text marked │
│         │     ( mic ) state  stop  │                   │
└─────────┴──────────────────────────┴───────────────────┘
Library:     folder and books | page view | indexing status, search
Assignments: list | editor | sources, marks checklist, export
Exam Prep:   subject and units | questions by marks | answer, viva
Revision:    due cards | card | topic mastery
Settings:    General, AI Providers, Voice, Library, Privacy
```

Detailed screen specifications are written at the start of the milestone that builds each screen.
