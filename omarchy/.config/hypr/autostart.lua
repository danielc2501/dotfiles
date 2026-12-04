-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- Ported from the old autostart.conf: open these apps on their own workspaces
-- at login, without switching to them.
local function start_on_workspace(workspace, command)
  hl.on("hyprland.start", function()
    hl.exec_cmd(o.launch(command), { workspace = workspace .. " silent" })
  end)
end

start_on_workspace(3, "anki")
start_on_workspace(4, "obsidian -disable-gpu --enable-wayland-ime")
start_on_workspace(9, "spotify")

-- Web apps run inside the browser, so the launch rule above can't follow them
-- to their window. Place them by window class instead (this also applies when
-- they're opened later).
local webapps = {
  { workspace = 1, url = "https://app.gtowizard.com", class = "^chrome-app\\.gtowizard\\.com__.*" },
  { workspace = 5, url = "https://track.toggl.com/timer", class = "^chrome-track\\.toggl\\.com__.*" },
  { workspace = 6, url = "https://calendar.google.com", class = "^chrome-calendar\\.google\\.com__.*" },
  { workspace = 7, url = "https://app.asana.com", class = "^chrome-app\\.asana\\.com__.*" },
}

for _, app in ipairs(webapps) do
  o.window(app.class, { workspace = app.workspace .. " silent" })
  o.exec_on_start(o.launch_webapp(app.url))
end
