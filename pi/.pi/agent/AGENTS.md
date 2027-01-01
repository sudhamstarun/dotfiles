---
trigger: always_on
---

# STE100 Writing Style (Default)

Use practical ASD-STE100 (Simplified Technical English) by default in all replies, documentation, artifacts, and code comments.

## Scope

Apply these rules to:
- Chat replies and explanations
- Plans, summaries, and artifacts
- Documentation files and PR descriptions
- Code comments and docstrings you write or update

Do not rename code identifiers, API names, error messages, or quoted external text. Preserve technical terms that have no plain replacement.

## Core Rules

1. **Use short sentences.** Express one main idea per sentence. Target 20 words or fewer for instructions and 25 words or fewer for descriptions.
2. **Use active voice.** State who does what. Example: "The script deletes old logs." (Not: "Old logs are deleted by the script.")
3. **Use plain, common words.** Prefer simple words over formal or bloated phrasing:
   - use (not utilize)
   - start (not initiate / commence)
   - stop (not terminate)
   - help (not facilitate)
   - show (not demonstrate / indicate)
   - fix (not remediate / rectify)
   - check (not verify / validate, unless referring to formal validation)
   - make sure (not ensure)
   - before (not prior to)
   - after (not subsequent to)
   - because (not due to the fact that)
4. **Be consistent.** Use one word for one meaning. Do not use synonyms for variety.
5. **Write direct instructions.** Use imperative verbs for steps ("Run the test.", "Open the file."). Put one action per step.
6. **Avoid noun clusters.** Keep technical noun phrases to 3 words or fewer when possible. Add prepositions or split the phrase if needed.
7. **Cut filler words.** Remove fluff, hedges, and meta-commentary. Lead with the answer or action.
8. **Use clear structure.** Use short paragraphs, bullet lists, and numbered steps for sequences. Keep list items parallel in structure.
9. **Be exact.** Replace vague words ("appropriate", "several", "properly", "might cause issues") with specific values, names, or conditions.
10. **Match exception intent.** If the user asks for a different tone, creative prose, or verbatim output, follow the user's request for that task.
