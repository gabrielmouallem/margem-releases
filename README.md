<p align="center">
  <img src=".github/icon.png" width="128" height="128" alt="Margem's icon">
</p>

<h1 align="center">Margem</h1>

<p align="center">Margem is a local-first Mac menu bar app that saves or pins comments to any spot in any app, lets you ask Claude or ChatGPT right there, and keeps everything in one searchable list.</p>

<p align="center">
  <img src=".github/margem-demo.gif" width="720" alt="A lease clause selected in a PDF, a comment pinned to it, a question, and Claude's answer appearing inside the comment">
  <br><sub>A drawing of the app, from Margem's page. The answer was written for it.</sub>
</p>

[Margem for Mac](https://getmargem.com/) · [Em português](https://getmargem.com/pt-br/) · [Watch the 20-second demo](https://getmargem.com/guides/ask-claude-about-selected-text-on-mac/#demo) · [CLI & MCP guide](https://getmargem.com/guides/margem-cli-and-mcp-server/) · [Pricing](https://getmargem.com/pricing.md) · [llms.txt](https://getmargem.com/llms.txt)

## Install

In Terminal:

```sh
curl -fsSL https://getmargem.com/install.sh | sh
```

It downloads `Margem.zip` from the latest release, checks its SHA-256 and its signature, puts Margem in Applications and opens it. Nothing else: no password, no other files. [Read the script](install.sh) first.

Or let Claude Code do it: paste *"Show me the command and help me install Margem on this Mac: curl -fsSL https://getmargem.com/install.sh | sh"*.

<details>
<summary>Downloading in a browser instead</summary>

Margem is not notarized by Apple yet, so your Mac stops a copy that came from a browser the first time.

1. Unzip it, drag Margem to Applications and open it. When your Mac says it can't check Margem, click **Done**.
2. Within the hour, open System Settings › Privacy & Security, scroll to Security and click **Open Anyway** next to Margem.
3. Click **Open** on the next warning and enter your Mac's password.

On macOS 14, Control-click Margem and choose Open. No Open Anyway button? This takes the browser's mark off Margem only:

```sh
xattr -dr com.apple.quarantine /Applications/Margem.app
```
</details>

## What it does

- **Save without a comment.** Point at a post on X, LinkedIn, Instagram or Threads, a Slack or WhatsApp message, or a passage in any app, press **⌃⌥M**, then **Return**. Every save lands in one list in the menu bar and Spotlight.
- **Pin comments in any app.** Point and press **⌃⌥M**, or select text and click **+**. The note stays on that spot: a PDF clause, a web sentence, a button, a Finder file, a YouTube timestamp or a line of code.
- **Ask in place.** Claude or ChatGPT answers inside the card, with the spot and surrounding text as context. Uses Claude Code or Codex already signed in on your Mac — no API key stored in Margem.
- **CLI & local MCP server for AI agents.** Connect Claude Code, Cursor, Codex or the Claude desktop app to `margem mcp` (local stdio, 5 lightweight tools, zero Node runtime) so an agent can search your comments, read the spot context, reply in the card and resolve only when you ask.
- **Local-first.** Your comments live in one file in `~/Library/Application Support/Margem`. No account.

## Guides

- [Save posts from X, LinkedIn, Instagram, Slack and WhatsApp in one list on Mac](https://getmargem.com/guides/save-posts-from-any-app-in-one-list-on-mac/)
- [Margem vs Readwise, Raindrop.io, Anybox, GoodLinks, Hypothesis, Glasp & Apple Quick Note](https://getmargem.com/guides/margem-vs-readwise-hypothesis-glasp-apple-notes/)
- [What can Margem reopen in each Mac app? (measured 10-app test)](https://getmargem.com/guides/mac-app-compatibility/)
- [Margem CLI and MCP server for AI agents](https://getmargem.com/guides/margem-cli-and-mcp-server/)
- [How to ask Claude about selected text in a Mac app](https://getmargem.com/guides/ask-claude-about-selected-text-on-mac/)

## Price

Free for 14 days with everything on. Then **$19 once** (**R$ 59,90** in Brazil, by card or Pix) — no subscription and no account. If you don't buy, your existing notes stay and still open.

Runs on **macOS 14 or later**, on a Mac with **Apple silicon**.

---

This repository only holds Margem's release files. The app's source is private.
