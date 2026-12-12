-- Rex configuration (~/.config/rex/init.lua)
-- Prefix: ctrl+a. Press ctrl+a twice to send a literal ctrl+a to the terminal.

rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Config
rex.bind("ctrl+a>shift+r", "client.config.reload")

-- Sessions
rex.bind("ctrl+a>g", "session.switch")
rex.bind("ctrl+a>shift+n", "session.new")
rex.bind("ctrl+a>p", "session.previous")
rex.bind("ctrl+a>n", "session.next")

-- Tabs
rex.bind("ctrl+a>t", "client.tab.new")
rex.bind("ctrl+a>,", "client.tab.previous")
rex.bind("ctrl+a>.", "client.tab.next")
rex.bind("ctrl+a>shift+x", "client.tab.close")

-- Panes
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>x", "pane.close")
rex.bind("ctrl+a>z", "pane.zoom")
