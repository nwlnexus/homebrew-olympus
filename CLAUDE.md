# homebrew-olympus

Part of **olympus-suite**. Suite-wide rules and the repo map come from the `olympus-suite` plugin (olympus-private marketplace); this file holds only this repo's own rules.

Homebrew tap for the `atlas` CLI. The only formula is `Formula/atlas.rb`.

- The formula is written by the atlas release automation in olympus-sdk. Do not hand-edit its version, URLs or sha256 values; fix the release automation instead.
- Change the formula's structure (dependencies, tests, caveats) only through a PR, and keep it valid Ruby.
- CI (`validate`) checks the Ruby syntax of every formula. The README documents no further local test steps.
- This repo is public: no internal hostnames, addresses, vault paths or secrets in any file, commit or PR.
