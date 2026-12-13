# qute-bitwarden-enhanced

Enhanced Bitwarden userscript for qutebrowser, based on the official `qute-bitwarden`.

## Features
- **Fill mode** (default): Matches items by URI, fills via `jseval` (fires `input`/`change` events). Falls back to `fake-key` if requested.
- **Add URI mode**: Pick an existing login and add the current page URL to its URIs.
- **Create mode**: Create a new login item pre-filled with the current URL.
- Session caching with `keyctl` (same as official script).
- Optional auto-fill when only one match exists.
- TOTP support.

## Dependencies
- `bw` (Bitwarden CLI) — must be logged in (`bw login`)
- `tldextract` (`pip install tldextract` or system package)
- `keyutils` / `keyctl` (for session caching)
- `rofi` or another dmenu-compatible tool
- Optional: `pyperclip` for TOTP clipboard

## Installation
Copy to your qutebrowser userscripts directory:

```bash
cp qute-bitwarden-enhanced ~/.local/share/qutebrowser/userscripts/
# or ~/.config/qutebrowser/userscripts/
chmod +x ~/.local/share/qutebrowser/userscripts/qute-bitwarden-enhanced
```

## Example keybindings (config.py)

```python
# Fill credentials
config.bind('zl', 'spawn --userscript qute-bitwarden-enhanced')
config.bind('zL', 'spawn --userscript qute-bitwarden-enhanced --auto-fill-single')

# Add current URL to an existing item
config.bind('za', 'spawn --userscript qute-bitwarden-enhanced --add-uri')

# Create new item for current page
config.bind('zn', 'spawn --userscript qute-bitwarden-enhanced --create')

# TOTP only
config.bind('zt', 'spawn --userscript qute-bitwarden-enhanced --totp-only')
```

## Notes
- URI matching uses `bw list items --url`. Add URIs to items for reliable matching.
- `--jseval` is the default (safer and more reliable on many sites). Use `--fake-key` if needed.
- Session is cached with `keyctl` for `--auto-lock` seconds (default 900).
- This is still on-demand (triggered by keybinding), not fully automatic autofill.
