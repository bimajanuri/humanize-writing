# Protocol — Voice Cloning (VOICE)

Goal: write in the **user's own style** (rhythm, diction, openings, transitions, punctuation habits) after one-time intake of a writing sample. VOICE is a **style layer**, not a standalone rewrite mode. It can be combined with any other mode (PARA, HUM, SLOP, GRAM, FULL, and so on).

VOICE shapes *how* the text sounds. Meaning lock, anti-hallucination, guardrails, and grammar gates still decide *what* is said and whether it is correct.

---

## 1. Storage

| Environment | Where the profile lives | How it is loaded |
|---|---|---|
| CLI agent (has shell) | `~/.config/humanize-writing/voice/profile.md` plus raw `.md` samples in `~/.config/humanize-writing/voice/samples/` | Read the file at the start of each task |
| Desktop / web (no shell) | Memory MCP entity `humanize-writing-voice` (observations = voice card lines) | `search_nodes` / `open_nodes`, then apply |

The profile is **never** stored inside `~/.agent-skills/humanize-writing/`, so `git pull` cannot overwrite it.

Persistence: the profile stays active until the user changes or resets it. Do not ask for the sample again each session.

---

## 2. Intake (one-time, or on "ganti gaya" / "update gaya")

1. **Get the sample.** Require one or more `.md` files uploaded by the user. Minimum about 500 words of the user's own writing. Warn if less and ask for more, because short samples give unreliable voice cards. If the user supplies another format or pasted text, stop and ask for `.md`. Do not convert, install a converter, or invent a sample.
2. **Read the sample.** Read the uploaded `.md` file(s) directly on every host. No conversion step, no CLI tool, no external runtime.
3. **Exclude non-voice text.** Skip quotes, citations, reference lists, code, and pasted third-party text. Only the user's own sentences count.
4. **Extract the voice card** using `templates/voice-card.md`. Every field needs evidence from the sample. Write `unknown` when the sample gives none; never invent traits.
5. **Show the card to the user** in short form and ask for confirmation or corrections (one message, not a questionnaire).
6. **Save.** CLI: copy the uploaded `.md` file(s) into `~/.config/humanize-writing/voice/samples/`, then write `profile.md` (back up the old one as `profile.<date>.bak.md` first). Desktop/web: update the memory entity.
7. **Confirm** in one line: which style is now active and that it applies until changed.

Reset: "lupakan gaya saya" or "reset voice" → delete or archive the profile, and fall back to the style presets.

---

## 3. Extraction rules

- Measure, do not guess: count average sentence length and the range, paragraph length, and how often the writer uses each connective, dash, semicolon, parenthesis, question, and exclamation mark.
- Record **deliberate quirks** the writer repeats (for example, a signature opener, frequent colloquial particles, lowercase style, a specific sentence rhythm). Only record quirks seen at least 3 times.
- Record **pronoun and address habits** (saya/aku/kami/gue, I/we, you/kamu/Anda).
- Record **words the writer avoids** only when the absence is clear across the sample.
- Do not record anything the sample does not show.

---

## 4. Application rules (when a profile is active)

1. **Preset is replaced.** The voice card takes the place of the style preset (`references/style-presets.md`) in Stage 1 point 5 of `core/workflow.md`. Never apply both.
2. **Sample overrides generic anti-patterns.** If the writer uses a pattern that `protocols/humanizer-<lang>.md` or `references/ai-lexicon-<lang>.md` would flag, and the sample uses it consistently, keep the pattern. Examples: heavy dash usage, rule-of-three lists, the same opener.
3. **Still removed, even with a profile:** factual additions, modality drift, fabricated proof, and grammar errors that are unintentional.
4. **Deliberate vs accidental.** A non-standard form that appears consistently in the sample (for example, informal spelling as a voice choice) is deliberate, so keep it. A one-off slip is an error, so fix it. When it is unclear, keep the form and add a `⚠️ Flag` note.
5. **Output stays in the input language** and follows the grammar rules for that language.
6. **Do not mimic the sample's content.** Copy style, not facts or sentences. Never reuse the sample's claims in a new text.
7. **Mismatch warning.** If the requested text clearly differs from the sample's genre (for example, a legal letter for a writer whose sample is casual blog posts), still apply the voice, but add one short note in the change log.

---

## 5. Change log entry

When a profile is applied, add one line to the change log: `Voice: <profile name or date> applied (<key traits, 2–3 items>).`

---

## 6. Safety

- Voice cloning is for the user's own writing or writing they are authorized to imitate. If the user asks to imitate someone else's style to pass it off as that person's writing, decline and offer to write in a neutral or the user's own voice.
- Never state or imply that a text was written by someone else.
