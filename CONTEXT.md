# Context

This repository contains an enhanced Bitwarden userscript for [qutebrowser](https://qutebrowser.org/).

## Background

qutebrowser is a keyboard-driven, vim-like browser based on QtWebEngine. It does not support standard WebExtensions (such as the official Bitwarden browser extension), so password manager integration is done via userscripts that call the Bitwarden CLI (`bw`) and inject credentials.

The official `qute-bitwarden` userscript (from the qutebrowser repository) works by:

- Matching items whose name contains the domain
- Using `fake-key` to type username + Tab + password
- Caching the unlocked session with `keyctl`

This enhanced version improves on that in several ways:

1. **URI matching** — Uses `bw list items --url` so items match based on saved URIs (the proper Bitwarden way).
2. **Better form filling** — Default is `jseval` which sets field values and dispatches `input`/`change` events. This is more reliable on modern JavaScript-heavy sites than `fake-key`.
3. **URI management** — `--add-uri` mode lets you quickly add the current page URL to an existing login item.
4. **Create mode** — `--create` lets you create a new login item with the current URL already attached.
5. **Auto-fill single** — Optional flag to fill immediately when only one match exists.

## Limitations

This is still an **on-demand** filler (triggered by a keybinding). It is not true automatic autofill like the Bitwarden browser extension (no content script, no inline suggestions on page load). Full WebExtension support in qutebrowser is not yet available.

## License

Based on the official qute-bitwarden userscript (GPL-3.0-or-later).
