# Audio

Highest-priority area of the product. Pass or fail targets are in PLAN.md under "M0 targets".

## Audio pipeline (highest priority)

`Mic → echo handling → speech detection → transcription → tutor → sentence splitter → text normaliser → voice → player`

- **States:** idle, listening, thinking, speaking, interrupted, recovering. One actor owns transitions. Every turn has an ID, so late audio or text from a cancelled turn is dropped.
- **Interruption:** lower the volume as soon as speech is detected, stop once it's confirmed, cancel generation, and record which sentence was actually heard.
- **Speakers:** Apple voice processing with built-in mic and speakers.
- **AirPods:** play to AirPods but listen with the Mac's mic by default. Using the AirPods mic drops Bluetooth into its lower-quality call mode. Voice processing is off here, because developers report failures when input and output devices differ.
- **Pronunciation:** Roman Hindi is converted to Devanagari before synthesis, with an editable dictionary for technical terms, units and formulas.

**Known so far:** VoxCPM2 weights are Apache-2.0 and list Hindi. A third-party project reports about 0.25 s to first audio and 3.2 GB peak on an M1 Pro. There are no M3 or Hinglish quality figures, and Kokoro's own card grades its Hindi voices C. Apple doesn't document what `mul_IN` does with Hinglish.

## Measured in M0

Measured on the M3 Mac with synthetic clips. None of this covers the student's own voice, live microphone, echo, Bluetooth or full-loop memory.

| Test | Result |
|---|---|
| Apple `hi_IN` and `mul_IN` | Identical output; Hinglish returned in Roman script with English terms intact |
| Apple `en_IN` | Weaker on Hindi |
| Supertonic-3, native ONNX | 0.38 s load, 761 MB peak |
| Supertonic, 4 steps | 0.22 s for a short sentence, 0.46 s for 4.4 s of audio; one short Hindi clip was transcribed wrongly |
| Supertonic, 5 steps | 0.25 s and 0.51 s; Hindi clips transcribed correctly |
| Supertonic, 6 steps | 0.29 s and 0.59 s |
| Kokoro-82M, Python on CPU | 1.67 s load, 0.6 to 1.2 s a sentence, 2,247 MB peak; Hindi needs GPL espeak-ng |
| Claude Code | First text 0.70 to 1.25 s, first sentence 1.12 to 1.70 s, interrupt acknowledged in 0.02 s |
| Codex | First text 2.57 to 5.86 s, first sentence 3.58 to 6.34 s |

## Decisions so far

- Speech to text: Apple `SpeechAnalyzer`. For Hinglish try `mul_IN`, then `hi_IN`, then `en_IN`, checked at runtime. Whisper turbo stays the fallback.
- Voice: Supertonic-3 leads, with the Mac's system voice as fallback. Not final until the user's listening test. VoxCPM2 (about 2.1 GB) only if the lightweight voices fail it; ask before downloading.
- The tutor writes Hindi in Devanagari and technical terms in English letters. Voices mispronounce Roman Hindi.
- Digits in a Hindi voice are read in Hindi even inside English sentences, so normalise them first.
