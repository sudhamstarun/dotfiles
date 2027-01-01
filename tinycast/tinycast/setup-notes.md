# Tinycast Setup Notes

Saved: 2026-12-30

## Installed
- **Tinycast `0.23.0`** (`brew install --cask tinycast`) → `/Applications/Tinycast.app`

## Shortcuts
- **Toggle Tinycast:** `⌘ Space` *(already bound; Spotlight key `64` is disabled)*
- **Contextual actions:** `⌘ K` *(built-in)*
- **Clipboard History:** `⇧ ⌘ V` or `⌥ ⌘ C` *(optional: replaces Maccy / CopyClip)*
- **Window Management (optional: replaces Magnet):**
  - Left / Right half: `⌃ ⌥ ←` / `⌃ ⌥ →`
  - Maximize / Almost Maximize: `⌃ ⌥ ↩` / `⌃ ⌥ ⇧ ↩`
  - Center: `⌃ ⌥ C`
  - Next / Previous Display: `⌃ ⌥ ⌘ →` / `⌃ ⌥ ⌘ ←`
  - Quarters: `⌃ ⌥ U` / `I` / `J` / `K`
- **Suggested per-app hotkeys (`Settings → Shortcuts`):**
  - `⌥ T` → Ghostty (or Alacritty)
  - `⌥ B` → Browser (Safari / Vivaldi / Firefox)
  - `⌥ D` → TickTick

## Quicklinks (`Settings → Quicklinks`)
| Name | Link |
|---|---|
| Google Search | `https://www.google.com/search?q={argument name="Query"}` |
| Search Selected Text | `https://www.google.com/search?q={selection}` |
| GitHub Search | `https://github.com/search?q={argument name="Query"}` |
| Homebrew Search | `https://formulae.brew.sh/formula/{argument name="Package"}` |
| Open Clipboard URL | `{clipboard}` |
| Maps Search | `https://maps.apple.com/?q={argument name="Place"}` |
| Home Folder | `~` |
| Downloads | `~/Downloads` |

## Snippets (`Settings → Snippets`)
Point Snippets directory to `~/.config/tinycast/snippets`:
- `date.md` (`;date`) → `{date}`
- `datetime.md` (`;dt`) → `{datetime}`
- `uuid.md` (`;uuid`) → `{uuid}`
- `clip-quote.md` (`;clipq`) → `"{clipboard}"`
- `meeting.md` (`;meet`) → Meeting notes template
- `bug-report.md` (`;bug`) → Bug report template
- `pr-template.md` (`;pr`) → PR template
