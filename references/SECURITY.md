# Security

## Security

| Threat | Safeguard |
|---|---|
| Agent reads files or runs commands | Tools and MCP off, read-only sandbox where offered, empty working folder, minimal environment |
| Instructions hidden in documents | Excerpts marked as untrusted data; model output can't trigger actions |
| Data sent to providers | Show which provider receives excerpts, per-subject local-only option, no telemetry |
| Credentials | API keys in Keychain only; agent logins never touched |
| Microphone and recordings | Visible mic state; audio not saved unless turned on; easy deletion |
| Malicious PDFs | Size and page limits, parsing in a separate XPC helper |
| Malformed AI output | Strict schema validation, limits, no HTML or script execution |
| Local database | User-only file permissions, relies on FileVault, encrypted export |

Recall can't be sandboxed because it launches agents, so these controls plus hardened runtime carry the weight.

## Provider sign-in policy

Checked during planning; recheck before distribution, since terms change.

- Anthropic: third-party apps may not offer Claude.ai login, route requests through users' plan credentials, or collect tokens. Launching the user's own unmodified CLI isn't directly addressed.
- OpenAI: the app-server page appears to restrict app-server sign-in for commercial or hosted services. This came from a summary, not the full text.
- Google: third-party software may not use the Gemini CLI's login, so Gemini is API key only.
- Before distributing Recall, confirm these policies or require API keys.

## Isolation findings from M0

- Claude Code and Codex both passed the planted-file test. Exact launch arguments are in `RecallKit/Sources/RecallProviders/`; don't loosen them without rerunning `recall-lab provider claude` and `recall-lab provider codex`.
- Open risk: Codex still reports tools such as `functions.exec` and `apply_patch`, though its file system is read-only.
- ONNX Runtime 1.22.0 has no telemetry code on macOS. Official 1.32.0 builds have telemetry on by default, so check before upgrading.
- Supertonic-3 weights use OpenRAIL-M, which carries use-based restrictions. Review them before distribution.
