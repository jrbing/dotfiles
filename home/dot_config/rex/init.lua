-- Migrated from tmux, Herdr, Ghostty and iTerm2.

-- tmux (~/.tmux.conf), prefix ctrl+b
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

rex.bind("ctrl+b>ctrl+a", "pane.send_key", { key = "ctrl+b" })
rex.bind("ctrl+b>e", "client.tab.new")
rex.bind("ctrl+l", "pane.send_key", { key = "ctrl+l" })
rex.bind("ctrl+b>ctrl+c", "session.new")
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })
rex.bind("ctrl+b>shift+-", "pane.split", { direction = "right" })
rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("repeat/h", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("repeat/j", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("repeat/k", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })
rex.bind("repeat/l", "pane.focus", { direction = "right" })
rex.bind("ctrl+b>shift+.", "pane.move", { direction = "down" })
rex.bind("ctrl+b>shift+,", "pane.move", { direction = "up" })
rex.bind("ctrl+b>shift+h", "pane.resize", { amount = 2, direction = "left" })
rex.bind("repeat/shift+h", "pane.resize", { amount = 2, direction = "left" })
rex.bind("ctrl+b>shift+j", "pane.resize", { amount = 2, direction = "down" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 2, direction = "down" })
rex.bind("ctrl+b>shift+k", "pane.resize", { amount = 2, direction = "up" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 2, direction = "up" })
rex.bind("ctrl+b>shift+l", "pane.resize", { amount = 2, direction = "right" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 2, direction = "right" })
rex.bind("ctrl+b>ctrl+h", "client.tab.previous")
rex.bind("repeat/ctrl+h", "client.tab.previous")
rex.bind("ctrl+b>ctrl+l", "client.tab.next")
rex.bind("repeat/ctrl+l", "client.tab.next")

-- Herdr (~/.config/herdr/config.toml), prefix ctrl+f
rex.bind("ctrl+f>ctrl+f", "pane.send_key", { key = "ctrl+f" })
rex.bind("ctrl+f>n", "client.tab.rename")
rex.bind("ctrl+f>,", "client.tab.previous")
rex.bind("ctrl+f>.", "client.tab.next")
rex.bind("ctrl+f>shift+,", "client.tab.move", { direction = "backward" })
rex.bind("ctrl+f>shift+.", "client.tab.move", { direction = "forward" })
rex.bind("ctrl+f>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+f>\\", "pane.split", { direction = "right" })
rex.bind("ctrl+f>ctrl+j", "pane.resize", { direction = "left" })
rex.bind("ctrl+f>ctrl+k", "pane.resize", { direction = "down" })
rex.bind("ctrl+f>ctrl+i", "pane.resize", { direction = "up" })
rex.bind("ctrl+f>ctrl+l", "pane.resize", { direction = "right" })

-- iTerm2 GlobalKeyMap
rex.bind("cmd+right", "pane.focus_next")
rex.bind("cmd+left", "pane.focus_previous")
rex.bind("shift+cmd+left", "pane.focus", { direction = "left" })
rex.bind("shift+cmd+right", "pane.focus", { direction = "right" })
rex.bind("shift+cmd+up", "pane.focus", { direction = "up" })
rex.bind("shift+cmd+down", "pane.focus", { direction = "down" })

-- iTerm2 profile Keyboard Map (identical in all five profiles)
rex.bind("ctrl+-", "pane.send_key", { key = "ctrl+shift+-" })   -- 0x1f
rex.bind("ctrl+2", "pane.send_key", { key = "ctrl+space" })     -- 0x00
rex.bind("ctrl+3", "pane.send_key", { key = "esc" })            -- 0x1b
rex.bind("ctrl+4", "pane.send_key", { key = "ctrl+\\" })        -- 0x1c
rex.bind("ctrl+5", "pane.send_key", { key = "ctrl+]" })         -- 0x1d
rex.bind("ctrl+6", "pane.send_key", { key = "ctrl+shift+6" })   -- 0x1e
rex.bind("ctrl+7", "pane.send_key", { key = "ctrl+shift+-" })   -- 0x1f
rex.bind("ctrl+8", "pane.send_key", { key = "backspace" })      -- 0x7f
rex.bind("ctrl+tab", "pane.send_key", { key = "tab" })          -- 0x09
