# Lua automations for TheFile.Ninja

Ready-to-use scripts for TheFile.Ninja Reforged Steel. Each one is a single `.lua` file: put it in the folder
the table names, under `%APPDATA%\TheFileNinjaRS\` (**Automation › Open scripts folder** opens it), and it shows up
in the command palette (Ctrl+Shift+P). Lua scripting is a Pro feature, and every new install has it for its first month.

Scripts that change files do it through the app's operation engine, so **Ctrl+Z takes back what a script did**.

| Script | Folder | What it does |
| --- | --- | --- |
| [check-checksum](check-checksum.lua) | `Scripts\` | Compares a file's MD5, SHA-1, SHA-256 or SHA-512 with the checksum on the clipboard; with nothing to compare, copies its SHA-256. |
| [copy-paths](copy-paths.lua) | `Scripts\` | The marked items' paths one per line, quoted, for PowerShell, for WSL, as Markdown links, or names only. |
| [changed-today](changed-today.lua) | `Scripts\Autostart\` | Ctrl+Alt+T shows only what changed today in the active pane; again shows everything. |
| [tidy-as-they-arrive](tidy-as-they-arrive.lua) | `Scripts\Autostart\` | Watches a folder (Downloads, say) and moves each new file into Pictures, Documents, Archives, Installers, Video or Music. |
| [find-duplicates](find-duplicates.lua) | `Scripts\` | Files with the same content in a folder and below; marks the extra copies in a flat view for you to delete. |
| [remove-empty-folders](remove-empty-folders.lua) | `Scripts\` | Folders that hold nothing, shown first, then sent to the Recycle Bin in one undoable operation. |
| [git-changes](git-changes.lua) | `Scripts\` | Every Git project in a folder with something to commit or push, in a folder of its own (`lua://changes/`). |
| [mp4-copies](mp4-copies.lua) | `Scripts\` | An MP4 copy beside each marked video, made by ffmpeg in the background. Needs ffmpeg. |
| [ai-picture-names](ai-picture-names.lua) | `Scripts\` | Names marked pictures by what they show, using your AI provider; every new name is shown first. |
| [lines-column](lines-column.lua) | `Scripts\Extensions\` | A Lines column with the line count of code and text files. |
| [csv-table](csv-table.lua) | `Scripts\Preview\` | Shows .csv and .tsv files as a sortable table in the preview pane. |

## The header

Each script starts with a header the app reads:

```lua
--@action Find duplicate files
--@id find-duplicates
--@description Finds files with the same content ...
--@tags cleanup, report, views
--@requires none
```

`--@requires` lists what the script may be asked permission for: `file_write`, `shell`, `terminal`,
`terminal_read`, `network`, `ai`. The app asks before a script uses one.

## Share yours

Made something useful? Post it in [Discussions › Automations](https://github.com/sandeberger/TheFileNinjaRS/discussions)
or open a pull request that adds it here with a line in the table.
