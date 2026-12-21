--@action What changed today
--@version 1.0.0
--@author TheFile.Ninja
--@id changed-today
--@description Ctrl+Alt+T: the active pane shows only what changed today; again, everything. Put it in Scripts\Autostart\ to have the key from the start.
--@tags filters, keys
--@requires none

-- A command of your own with a key of its own. It is in the command palette
-- (Ctrl+Shift+P) and in Automation › Commands while the app runs. Combine it
-- with a flat view (every file below the folder in one list) to see what
-- changed anywhere in a project.

local KEY = "Ctrl+Alt+T"

cmd.register{
  id          = "script.changed_today",
  name        = "Show only what changed today",
  description = "The active pane shows what changed today; again: everything",
  category    = "Scripts",
  action      = function()
    local p = pane.active()
    for _, filter in ipairs(p:get_column_filters()) do
      if filter.column == "modified" then
        p:clear_column_filter("modified")
        ui.status("Showing everything again")
        return
      end
    end
    p:set_column_filter("modified", "today")
    ui.status("Only what changed today (" .. KEY .. " again: everything)")
  end,
}

if not cmd.set_shortcut("script.changed_today", KEY) then
  print(KEY .. " is taken: change KEY at the top of this script.")
end
