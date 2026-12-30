-- ============================================================
--  Vishwash Hyper Key Setup (Hammerspoon)
--  Caps Lock (hold) = Hyper key. Caps Lock (tap) = Escape.
--  Hyper + / dabao kabhi bhi, saare shortcuts dikh jayenge.
-- ============================================================

local hyper = { "cmd", "alt", "ctrl", "shift" }

-- ---------- Helpers ----------
local function alert(msg, secs)
  hs.alert.show(msg, secs or 1.6)
end

-- Pehla app jo installed mile, use kholo
local function launchFirst(names)
  for _, name in ipairs(names) do
    if hs.application.launchOrFocus(name) then
      return true
    end
  end
  alert("App nahi mila: " .. table.concat(names, " / "))
  return false
end

local function openPath(path)
  os.execute('mkdir -p "' .. path .. '"')
  os.execute('open "' .. path .. '"')
end

local home = os.getenv("HOME")
local study = home .. "/Study"

-- Study folders pehle se bana do
os.execute('mkdir -p "' .. study .. '/Python" "' .. study .. '/Java" "' .. study .. '/Web/HTML" "' .. study .. '/Web/CSS" "' .. study .. '/Web/JS" "' .. study .. '/Notes"')

-- ---------- Window control ----------
local function moveWindow(fn)
  local win = hs.window.focusedWindow()
  if not win then return end
  local f = win:frame()
  local screen = win:screen():frame()
  fn(f, screen)
  win:setFrame(f)
end

hs.hotkey.bind(hyper, "left", function()
  moveWindow(function(f, s) f.x, f.y, f.w, f.h = s.x, s.y, s.w / 2, s.h end)
end)

hs.hotkey.bind(hyper, "right", function()
  moveWindow(function(f, s) f.x, f.y, f.w, f.h = s.x + s.w / 2, s.y, s.w / 2, s.h end)
end)

hs.hotkey.bind(hyper, "up", function()
  moveWindow(function(f, s) f.x, f.y, f.w, f.h = s.x, s.y, s.w, s.h end)
end)

hs.hotkey.bind(hyper, "down", function()
  moveWindow(function(f, s)
    f.w, f.h = s.w * 0.7, s.h * 0.8
    f.x, f.y = s.x + (s.w - f.w) / 2, s.y + (s.h - f.h) / 2
  end)
end)

-- ---------- Apps ----------
hs.hotkey.bind(hyper, "v", function() launchFirst({ "Visual Studio Code", "Cursor" }) end)
hs.hotkey.bind(hyper, "b", function() launchFirst({ "Google Chrome", "Arc", "Safari" }) end)
hs.hotkey.bind(hyper, "t", function() launchFirst({ "Ghostty", "iTerm", "Terminal" }) end)
hs.hotkey.bind(hyper, "f", function() launchFirst({ "Finder" }) end)
hs.hotkey.bind(hyper, "n", function() launchFirst({ "Obsidian", "Notes" }) end)
hs.hotkey.bind(hyper, "m", function() launchFirst({ "Spotify", "Music" }) end)
hs.hotkey.bind(hyper, "a", function() launchFirst({ "Calendar" }) end) -- A = Agenda, kyunki C CSS ke liye hai
hs.hotkey.bind(hyper, "w", function() launchFirst({ "WhatsApp" }) end)

-- ---------- Study folders: seedha VS Code mein khulte hain ----------
local function openInVSCode(path)
  os.execute('mkdir -p "' .. path .. '"')
  -- -r = usi window mein kholo, har baar nayi window nahi
  local ok = os.execute('"/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" -r "' .. path .. '"')
  if not ok then
    alert("VS Code nahi mila — pehle install karo")
    openPath(path)
  end
end

hs.hotkey.bind(hyper, "j", function() openInVSCode(home .. "/java") end)       -- J = Java
hs.hotkey.bind(hyper, "p", function() openInVSCode(home .. "/python") end)  -- P = Python (tumhara asal folder)
hs.hotkey.bind(hyper, "h", function() openInVSCode(home .. "/HTML") end)  -- H = HTML course folder
hs.hotkey.bind(hyper, "c", function() openInVSCode(home .. "/HTML") end)    -- C = CSS
hs.hotkey.bind(hyper, ";", function() openInVSCode(home .. "/Documents/JS") end)  -- ; = JavaScript (tumhara asal folder)
hs.hotkey.bind(hyper, "e", function() openInVSCode(home .. "/HTML") end)        -- E = poora Web folder

-- ---------- Study Mode: Caps + S ----------
-- VS Code left half, browser (Python video) right half
hs.hotkey.bind(hyper, "s", function()
  alert("📚 Study Mode ON — phone side mein rakho!")
  launchFirst({ "Visual Studio Code", "Cursor" })
  hs.timer.doAfter(1.2, function()
    local win = hs.window.focusedWindow()
    if win then
      local s = win:screen():frame()
      win:setFrame({ x = s.x, y = s.y, w = s.w / 2, h = s.h })
    end
    hs.urlevent.openURL("https://www.youtube.com/watch?v=gfDE2a7MKjA")
    hs.timer.doAfter(1.5, function()
      local bwin = hs.window.focusedWindow()
      if bwin then
        local s = bwin:screen():frame()
        bwin:setFrame({ x = s.x + s.w / 2, y = s.y, w = s.w / 2, h = s.h })
      end
    end)
  end)
end)

-- ---------- 50-min focus timer: Caps + 9 ----------
local focusTimer = nil
hs.hotkey.bind(hyper, "9", function()
  if focusTimer then
    focusTimer:stop()
    focusTimer = nil
    alert("⏹ Focus timer band")
    return
  end
  alert("⏰ 50 minute focus shuru! (band karne ke liye phir Caps+9)")
  focusTimer = hs.timer.doAfter(50 * 60, function()
    focusTimer = nil
    hs.sound.getByName("Glass"):play()
    hs.notify.new({ title = "Focus complete 🎉", informativeText = "50 minute ho gaye. 10 minute break lo, paani piyo." }):send()
    alert("🎉 50 minute complete! Break time.", 4)
  end)
end)

-- ---------- System ----------
hs.hotkey.bind(hyper, "l", function() hs.caffeinate.lockScreen() end)

hs.hotkey.bind(hyper, "k", function()
  local on = hs.caffeinate.toggle("displayIdle")
  alert(on and "☕ Mac jaagta rahega (sleep off)" or "😴 Normal sleep wapas on")
end)

hs.hotkey.bind(hyper, "0", function()
  local mic = hs.audiodevice.defaultInputDevice()
  if mic then
    local muted = not mic:muted()
    mic:setMuted(muted)
    alert(muted and "🔇 Mic mute" or "🎙 Mic on")
  end
end)

-- Screenshot (area select)
hs.hotkey.bind(hyper, "4", function()
  hs.eventtap.keyStroke({ "cmd", "shift" }, "4")
end)

-- Config reload
hs.hotkey.bind(hyper, "r", function()
  hs.reload()
end)

-- ---------- Help: Caps + / ----------
hs.hotkey.bind(hyper, "/", function()
  alert(
    "HYPER (Caps hold) +\n" ..
    "J Java   P Python   H HTML\n" ..
    "C CSS   ; JavaScript   E Web folder\n" ..
    "S Study Mode   9 Focus timer\n" ..
    "V VS Code   B Browser   T Terminal\n" ..
    "N Notes   M Music   A Calendar   W WhatsApp   U Muse\n" ..
    "← → ↑ ↓ Window size/position\n" ..
    "L Lock   K Keep awake   0 Mic mute\n" ..
    "4 Screenshot   R Reload   / Ye help",
    6
  )
end)

alert("⚡ Vishwash Hyper System ready! Caps + / = shortcuts", 2.5)
-- ---------- Muse kholo: Caps + U ----------
hs.hotkey.bind(hyper, "u", function()
  alert("👋 Muse khul raha hai...")
  if not hs.application.launchOrFocus("Muse") then
    hs.urlevent.openURL("https://muse.ai")
  end
end)
