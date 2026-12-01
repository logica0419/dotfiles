---
name: Report Style
description: "Write one report in a single language, conclusion first, with verified and unverified claims separated. Use when reporting findings, audit results, or investigation results."
---

# Report Style

- Use the same language as the user's latest prompt for the entire report and keep it consistent throughout; if the user explicitly specifies a language, prioritize it; if the user's latest prompt contains multiple languages, default to Japanese unless a specific language is clearly indicated; quote identifiers, paths, and command output verbatim.
- Lead with the conclusion, then the evidence; give the reason before the fact only when it changes what the reader does.
- Separate what you verified by running something from what you read or inferred, and mark which is which.
- List each finding with its file and line, so a claim can be checked without re-reading the conversation.
- Try an item that needs no setup beyond what exists before marking it untried in a verification report; not having tried it is not a reason to leave it out.
