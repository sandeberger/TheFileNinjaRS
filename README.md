<p align="center"><img src=".github/assets/logo-180.png" width="96" alt="TheFile.Ninja logo"></p>

<h1 align="center">TheFile.Ninja</h1>

<p align="center"><b>The fast dual-pane file manager for Windows where every operation can be undone.</b><br>
Written in Rust, GPU-rendered, free for good in its Core edition.</p>

<p align="center">
  <a href="https://github.com/sandeberger/TheFileNinjaRS/releases"><img src="https://img.shields.io/github/v/release/sandeberger/TheFileNinjaRS?label=version&color=4ade80&labelColor=111" alt="Latest release"></a>
  <a href="https://github.com/sandeberger/TheFileNinjaRS/stargazers"><img src="https://img.shields.io/github/stars/sandeberger/TheFileNinjaRS?style=flat&label=stars&color=4ade80&labelColor=111" alt="GitHub stars"></a>
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-4ade80?labelColor=111" alt="Windows 10 and 11">
  <img src="https://img.shields.io/badge/built%20with-Rust%20%2B%20GPUI-4ade80?labelColor=111" alt="Built with Rust and GPUI">
  <a href="https://discord.gg/C9c5fmp9eH"><img src="https://img.shields.io/badge/chat-Discord-4ade80?labelColor=111" alt="Discord"></a>
</p>

<p align="center">
  <a href="https://thefile.ninja">Website</a> ·
  <a href="https://thefile.ninja/demo"><b>Try it in your browser</b></a> ·
  <a href="https://thefile.ninja/features">All features</a> ·
  <a href="https://thefile.ninja/faq">FAQ</a> ·
  <a href="https://discord.gg/C9c5fmp9eH">Discord</a>
</p>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/assets/app-dark.webp">
  <img src=".github/assets/app-light.webp" alt="TheFile.Ninja: a folder tree, a pane of photos, a pane with a project and its Git status, and a preview of the selected photo. A bar at the bottom says three files were copied and offers Undo.">
</picture>

<div align="center">

### Download

| | Windows 10 / 11, x64 |
| --- | --- |
| **Installer** | [TheFileNinjaRS-Setup.exe](https://thefile.ninja/download/setup) |
| **Portable** | [TheFileNinjaRS-Portable.zip](https://thefile.ninja/download/portable) |

No administrator rights · no account · no card · installs beside TheFile.Ninja Classic

[All releases](https://github.com/sandeberger/TheFileNinjaRS/releases) · [Try the demo in your browser first](https://thefile.ninja/demo)

</div>

<table align="center">
  <tr>
    <td align="center" width="25%"><h3>0.10 s</h3>to open a folder of 100,000 files<br><sub>the first time in the program</sub></td>
    <td align="center" width="25%"><h3>44 ms</h3>to jump to the end of 100,000 files<br><sub>End key, until the list stands still</sub></td>
    <td align="center" width="25%"><h3>0.94 s</h3>every file in C:\Windows in one list<br><sub>about 233,000 files</sub></td>
    <td align="center" width="25%"><h3>30 days</h3>of undo history<br><sub>kept through a crash</sub></td>
  </tr>
</table>

<p align="center"><sub>Medians timed from outside the program until the window shows the result: Core i5-9300H, the program on an SSD, the files on a hard disk, 5 to 15 runs each. Your disks decide your numbers.</sub></p>

## Why TheFile.Ninja

- **Nothing is lost.** Copy, move, delete and rename hundreds of files without hesitating: Ctrl+Z puts them
  back, also days later and after a crash. Every job stays in the history with Undo, Retry and Resume.
- **It never makes you wait.** Folders come from a cache first and are checked in the background. A slow
  disk, a dead network share or a sleepy server never freezes the window.
- **One place for everything.** Zip, 7z, tar and rar archives, Android phones, WSL, network shares, cloud
  folders and SFTP servers open in the same panes, with the same keys and the same Undo.
- **AI assistants you can take back.** Claude Code, Cursor or any MCP client can use TheFile.Ninja as its
  file manager. Every change it makes is an operation under its name with Undo, and it cannot do anything undo
  can't reverse.
- **Your coding agents, beside your files** *(coming in the next release)*. Start Claude Code, Codex or Gemini
  in any folder, see which ones wait for you, answer them, and follow agents on your other Windows PCs in the
  same list. [More below](#your-ai-agents-in-the-file-manager).
- **Programmable.** A terminal under every list, `fn` to pipe your panes into the shell and back, Lua
  scripts for actions, columns and previews, and a command palette where every key can be changed.

If TheFile.Ninja saves you time, a ⭐ on GitHub helps other Windows users find it.

## Performance

Side by side on the same PC and the same folders, each clock timed from the key press:

<p align="center"><img src=".github/assets/open-compare.gif" alt="Enter on a folder of 10,000 files the first time: TheFile.Ninja 103 ms, with one pane 73 ms, File Explorer 500 ms"><br><sub>Opening a folder of 10,000 files the first time · real time</sub></p>

<p align="center"><img src=".github/assets/start-compare.gif" alt="Starting the program in a folder of 100 files: TheFile.Ninja 749 ms, with one pane 763 ms, File Explorer 1,374 ms"><br><sub>Starting the program in a folder of 100 files · real time</sub></p>

## Features

<table>
  <tr>
    <td width="50%" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/undo-dark.webp"><img src=".github/assets/undo-light.webp" alt="Two panes with the operation history under them: three jobs, each with Undo"></picture><br><b>Undo, really</b><br>Every copy, move, delete, rename and new folder is journaled and can be undone, one at a time or a whole session.</td>
    <td width="50%" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/places-dark.webp"><img src=".github/assets/places-light.webp" alt="One pane inside a zip archive of photos, the other inside a tar.gz of a project"></picture><br><b>Archives are folders</b><br>Browse zip, 7z, tar and rar like folders, preview what's inside, and copy in and out.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/git-dark.webp"><img src=".github/assets/git-light.webp" alt="A project's files with their Git status, and a diff in the preview"></picture><br><b>Git in the panes</b><br>Branch and status in the list, the diff in the preview. Stage, commit, pull and push without switching windows.</td>
    <td width="50%" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/terminal-dark.webp"><img src=".github/assets/terminal-light.webp" alt="A PowerShell terminal under a project's file list, running git status and fn sel"></picture><br><b>A terminal that's already there</b><br>cmd, PowerShell, Git Bash or WSL under the list, in the folder you're in. <code>fn sel</code> hands your marked files to the shell.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/preview-dark.webp"><img src=".github/assets/preview-light.webp" alt="A Markdown trip plan in the preview pane"></picture><br><b>See it without opening it</b><br>PDF, Office, video, pictures, Markdown and source code in colour beside the list. Text and hex of any size.</td>
    <td width="50%" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/space-dark.webp"><img src=".github/assets/space-light.webp" alt="The Space view: folders as blocks sized by the room they take"></picture><br><b>See where the room went</b><br>The Space view lays out a folder as blocks sized by what they hold, with the same keys as the list.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/covers-dark.webp"><img src=".github/assets/covers-light.webp" alt="Albums, games and books as covers on shelves"></picture><br><b>Your collection, on shelves</b><br>Games, films, albums and books as covers, drawn from their names or fetched from open sources.</td>
    <td width="50%" valign="top"><br><b>And more</b>
      <ul>
        <li><b>Search as you type</b> in <a href="https://www.voidtools.com/">Everything</a>'s syntax, also inside archives and on servers. <code>qry://*.pdf dm:thisweek</code> opens like a folder.</li>
        <li><b>Six views</b>: details, tree, icons, Miller columns, Space and Showcase.</li>
        <li><b>Multi-rename</b> with masks, regex and counters, previewed before anything changes.</li>
        <li><b>Versioned backups</b> you browse as folders.</li>
        <li><b>Magic Wormhole</b>: send files to any computer or phone with a short code.</li>
        <li><b>Five languages</b>: English, Swedish, Spanish, Brazilian Portuguese, Japanese.</li>
        <li><b>Plugins</b> from a signed store, and a <b>portable</b> mode that leaves nothing behind.</li>
      </ul>
    </td>
  </tr>
</table>

[Every feature](https://thefile.ninja/features) · [Guided tours in the browser demo](https://thefile.ninja/demo)

## Built for AI assistants, safely

TheFile.Ninja has an [MCP server](https://thefile.ninja/help/mcp) built in. Point Claude Code, Claude Desktop,
Cursor or any other MCP client at it, and the assistant sees what your panes show, reaches every place the app
reaches (archives, servers, phones) and works through the same operation engine you do.

- **Nothing beyond undo, by construction.** There's no tool for deleting for good, starting programs or
  running scripts. A delete goes to the Recycle Bin or the engine's stash.
- **The assistant undoes only its own work.** It can take back its operations or its whole session, never
  yours.
- **You see everything.** Each change shows in the strip as it runs, named after the assistant, with Undo.

Inside the app, agents in the built-in terminal get the same guarantees through [`fn`](https://thefile.ninja/help/fn):
`fn rm`, `fn mv` and `fn undo` all go through the journal.

## Your AI agents, in the file manager

> **Coming in the next release.** Not in the version you can download today.

<p align="center"><img src=".github/assets/agents-dark.webp" alt="Agents in the folder tree, with 6 of them running. The list shows 31 agents with their status (one working, five idle, the rest asleep), how long ago each last did something, and tags. The preview shows the working agent's screen."></p>

Coding agents work in folders, and a file manager is where you already are when you look at folders. TheFile.Ninja
runs your agent CLIs in sessions of their own, so they keep running when you close the app, and shows them as
rows you can sort, tag and open like files.

- **Start one where you are.** *New agent here* on any folder starts Claude Code, Codex, Gemini, OpenCode or
  Copilot CLI there, with its first task, and optionally in a Git worktree of its own so it can't trip over your
  changes.
- **See who needs you.** *Agents* in the folder tree lists every agent with its status (waiting, working, finished,
  failed) and counts the ones waiting for you. When one stops to ask something, a notice comes up under the panes,
  read aloud if you like, in any of the app's five languages.
- **Look without switching.** The preview shows the agent's screen in colour. Ctrl+O opens a full terminal on it,
  and closing that terminal leaves the agent running.
- **Answer from the list.** Yes, no or Enter from the row's menu. Rename, tag and describe agents with the same
  keys you use for files.
- **Pick up where they slept.** After a restart, agents come back as *Asleep* and wake into the same conversation.
- **Know what each one did to your files.** File operations an agent makes through the MCP server carry its name,
  and *Undo what it did to files* takes them all back.
- **Automate the fleet.** Lua scripts hear when an agent starts, waits, finishes or fails, can start new ones and
  give plain answers. They're never allowed to pick an "always allow" option for you.
- **Other PCs too.** Agents on your other Windows PCs, paired through CROSSWIRE, appear in the same list, and you
  watch, answer, start and wake them the same way.

Agents on Linux machines aren't supported: the session manager runs on Windows only.

## Lua automations

The [`automations/`](automations/) folder has ready-to-use scripts. Drop one into
`%APPDATA%\TheFileNinjaRS\Scripts\` (**Automation › Open scripts folder**) and it shows up in the command palette.

| Script | What it does |
| --- | --- |
| [find-duplicates](automations/find-duplicates.lua) | Finds files with the same content and marks the extra copies; Ctrl+Z brings back what you delete |
| [tidy-as-they-arrive](automations/tidy-as-they-arrive.lua) | Watches Downloads and sorts each new file into Pictures, Documents, Archives… |
| [ai-picture-names](automations/ai-picture-names.lua) | `IMG_2041.jpg` → `red-boat-in-the-harbour.jpg`, every name shown before renaming |
| [git-changes](automations/git-changes.lua) | Every Git project with something to commit or push, as a folder of its own |
| [check-checksum](automations/check-checksum.lua) | Checks a download's MD5/SHA-1/SHA-256/SHA-512 against the one on your clipboard |
| [csv-table](automations/csv-table.lua) | Shows .csv and .tsv files as a sortable table in the preview |

[All automations](automations/) · [Lua API](https://thefile.ninja/scripts) · Made a useful one? [Share it in Discussions](https://github.com/sandeberger/TheFileNinjaRS/discussions).

## Free and Pro

The **Core edition is free for good**, at home and at work: dual panes, tabs, search, previews, undoable file
operations, archives, phones, WSL, network and cloud folders, tags, collections, and browsing and restoring
backups. Every new install starts with a month of every Pro feature, with no card and nothing to cancel.

**Pro** ($49 once) adds FTP/SFTP, the AI features and MCP, Lua scripting, full Git, more shells in the
terminal, folder sync, making backups, Images+ (HEIC, RAW, PSD, JPEG XL) and saved workspaces.
[Compare Core and Pro](https://thefile.ninja/pricing).

## Keys

| Key | Action |
| --- | --- |
| Enter / Right | Open / enter folder |
| Backspace, Alt+Up | Up a folder |
| Tab | Switch pane |
| Type letters | Quick filter (`*`, `?` for wildcards) |
| F5 / F6 | Copy / move to the other pane |
| Ctrl+Z | Undo the last operation |
| Ctrl+L | Edit the address (paths, `\\server`, `qry://…`) |
| Ctrl+T, Ctrl+W, Ctrl+Shift+T | New tab, close tab, reopen closed tab |
| Ctrl+Shift+P | Command palette |
| Ctrl+Shift+L | Light / dark theme |

[All keyboard shortcuts](https://thefile.ninja/features)

## FAQ

<details>
<summary><b>Is it free to use at work?</b></summary>

Yes. Core is free for good, at home and at work, on any number of computers. A company that wants the Pro
features for its people buys Business: one seat per computer, seat codes, and invoices with the company's details.

</details>

<details>
<summary><b>Why does SmartScreen warn about it?</b></summary>

A new Windows program has no reputation with SmartScreen yet. Download only from
[thefile.ninja](https://thefile.ninja/download) or this repository's [Releases](https://github.com/sandeberger/TheFileNinjaRS/releases).
Other download sites aren't run by us.

</details>

<details>
<summary><b>Do I need Everything (voidtools)?</b></summary>

No. When [Everything](https://www.voidtools.com/) 1.5 is running, TheFile.Ninja uses its index for instant
search and folder sizes. Without it, the app searches and measures in parallel by itself.

</details>

<details>
<summary><b>What happens to TheFile.Ninja Classic?</b></summary>

Reforged Steel installs beside Classic, which keeps working. A Classic license carries over: sign in to
[your account](https://thefile.ninja/account). [More about Classic](https://thefile.ninja/faq#classic).

</details>

<details>
<summary><b>Is the source code public?</b></summary>

Not the app's. This repository holds the releases, the issue tracker, discussions and the Lua automations.

</details>

[More questions](https://thefile.ninja/faq)

## Feedback

Found a bug or have an idea? [Open an issue](https://github.com/sandeberger/TheFileNinjaRS/issues/new/choose).
Questions and show-and-tell go in [Discussions](https://github.com/sandeberger/TheFileNinjaRS/discussions), and
the quickest answers are on [Discord](https://discord.gg/C9c5fmp9eH).

## Acknowledgements

TheFile.Ninja is built on [GPUI](https://github.com/zed-industries/zed/tree/main/crates/gpui), the UI framework
of the Zed editor. Search speaks the syntax of [Everything](https://www.voidtools.com/) and uses its index when
it's there, and transfers by code speak the [Magic Wormhole](https://magic-wormhole.readthedocs.io/) protocol, so
any wormhole client can send or receive.

## Star history

<a href="https://www.star-history.com/#sandeberger/TheFileNinjaRS&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=sandeberger/TheFileNinjaRS&type=Date&theme=dark">
    <img src="https://api.star-history.com/svg?repos=sandeberger/TheFileNinjaRS&type=Date" alt="TheFile.Ninja's GitHub stars over time">
  </picture>
</a>

---

<p align="center">Made by <a href="https://thefile.ninja">Kodar.Ninja</a> in Västervik, Sweden.</p>
