---
name: Reuse First
description: "Check for an established library, pattern, or upstream issue before writing new code. Use when adding a dependency, hand-rolling a helper, or picking an approach."
---

# Reuse First

## Before writing new code

- Look for an established library or pattern before writing new code and indicate if it is widely recognized and used in the industry as a standard practice; check how comparable projects solved the same problem before designing an interface, a CLI surface, or a CI shape.
- Keep sibling projects that share a domain aligned with each other: when one of them is established, match its tooling, docs layout, and conventions instead of introducing a new shape.
- Do not add a dependency that only saves a few lines.

## Before reporting upstream

- Search the target project's open and closed issues for the same report before filing, and state the result.
- Treat "this looks like a bug" as unverified until a reproduction or a failing case backs it.
