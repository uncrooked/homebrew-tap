# Uncrooked, from your terminal

```
brew install --cask uncrooked/tap/uncrooked
```

[Uncrooked](https://uncrooked.app/?from=homebrew) is a Mac app for people who build web pages with Claude Code, Codex, OpenCode (version 2) or Pi. Point at what's wrong on your page in your own browser and say it: your words land in the chat that is building it, each thing with its place in the code. What you say is written down on your own Mac.

**It needs** a Mac with Apple silicon, macOS 15 or later, and Chrome, Safari, Edge, Brave or Vivaldi. OpenCode needs version 2.0 or later (no config files edited). Pi needs version 1.0 or later (joining adds one small file in `~/.pi/agent/extensions/`; type `/reload` in any Pi chat that was open before joining). In Cursor you paste the note yourself.

**What it costs**: the first 10 recordings are free, after that it is [a subscription](https://uncrooked.app/buy?from=homebrew).

**To begin**: `open /Applications/Uncrooked.app`. It shows you the rest, and it keeps itself up to date.

**To remove it**: choose "Take everything out" in its menu, then `brew uninstall --cask uncrooked`.

The app is made, signed and sold by Meridian 15 Ltd., Calgary, Alberta, Canada, and checked by Apple. Homebrew fetches it from uncrooked.app and compares it with the fingerprint in [Casks/uncrooked.rb](Casks/uncrooked.rb). Questions: hello@uncrooked.app
