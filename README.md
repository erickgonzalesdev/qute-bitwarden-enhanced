# qute-bitwarden-enhanced

Enhanced Bitwarden userscript for qutebrowser, based on the official `qute-bitwarden`.

## Features
- **Fill mode** (default): Matches items by URI, fills via `jseval` (fires `input`/`change` events). Falls back to `fake-key` if requested.
- **Add URI mode**: Pick an existing login and add the current page URL to its URIs.
- **Create mode**: Create a new login item pre-filled with the current URL.
- Session caching with `keyctl` (same as official script).
- Optional auto-fill when only one match exists.
- TOTP support.

## Installation

### NixOS with Home Manager

```nix
# flake.nix
inputs.qute-bitwarden-enhanced.url = "github:erickgonzalesdev/qute-bitwarden-enhanced";
```

```nix
imports = [ inputs.qute-bitwarden-enhanced.homeManagerModules.default ];

programs.qute-bitwarden-enhanced.enable = true;
```

`home-manager switch` installs the userscript, puts `bw` on your PATH, and adds the bindings below. The userscript wrapper supplies `rofi`, `keyctl`, Python, `tldextract`, and `pyperclip`. Home Manager's qutebrowser program is turned on unless that option is already set. Set `programs.qute-bitwarden-enhanced.keyBindings = false` to skip the bindings.

Log in once in a terminal:

```bash
bw login
bw unlock
```

### Nix without Home Manager

```bash
nix profile install github:erickgonzalesdev/qute-bitwarden-enhanced
mkdir -p ~/.config/qutebrowser/userscripts
ln -sfn "$(command -v qute-bitwarden-enhanced)" ~/.config/qutebrowser/userscripts/qute-bitwarden-enhanced
```

That install also puts `bw` on your PATH. Add the bindings below to `~/.config/qutebrowser/config.py`, then `bw login` and `bw unlock`.

### Other Linux

Install `bw` (and run `bw login`), `keyctl` (`keyutils`), `rofi` or another dmenu tool, and `tldextract` (`pip install tldextract`). `pyperclip` is optional and is used to copy TOTP codes.

```bash
cp qute-bitwarden-enhanced ~/.config/qutebrowser/userscripts/
chmod +x ~/.config/qutebrowser/userscripts/qute-bitwarden-enhanced
```

## Keybindings

Home Manager installs these. Other setups add them to `config.py`:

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
