-- Starts Zeko and shows what this executor can and can't do. Nothing is sent anywhere.
local FROM = "https://raw.githubusercontent.com/AFG-Master/zeko-script/main/"
local env, out = getfenv(), {}
local function add(...) out[#out + 1] = table.concat({ ... }, " ") end
local function try(name, f)
	local ok, r = pcall(f)
	add(ok and r ~= false and "ok  " or "BAD ", name, ok and (type(r) == "string" and r or "") or tostring(r):sub(1, 90))
end
local logs, from = game:GetService("LogService"), os.clock()
local errors = {}
local listen = logs.MessageOut:Connect(function(m, t)
	if m:find("Zeko") and t ~= Enum.MessageType.MessageOutput and #errors < 8 then errors[#errors + 1] = m:sub(1, 160) end
end)
if not getgenv().Zeko then loadstring(game:HttpGet(FROM .. "loader.lua?t=" .. os.time()))() end
while not getgenv().Zeko and os.clock() - from < 20 do task.wait(0.1) end
task.wait(1.5)
local Z = getgenv().Zeko
local ok, name, version = pcall(function() return identifyexecutor() end)
add("Executor", ok and tostring(name) or "?", ok and tostring(version or "") or "")
local cam = workspace.CurrentCamera.ViewportSize
add("Zeko", Z and tostring(Z.version) or "DID NOT START", " screen", math.round(cam.X) .. "x" .. math.round(cam.Y))
local missing = {}
for _, f in { "readfile", "writefile", "isfile", "listfiles", "makefolder", "delfile", "getcustomasset", "gethui", "request", "setfpscap", "getfpscap", "fireproximityprompt", "firetouchinterest", "fireclickdetector" } do
	if type(env[f]) ~= "function" then missing[#missing + 1] = f end
end
add("Missing:", #missing > 0 and table.concat(missing, ", ") or "nothing")
try("save and read a file", function() writefile("Zeko/check.txt", "a\nb") return readfile("Zeko/check.txt") == "a\nb" end)
try("list files", function() local l = listfiles("Zeko/walls") return #l .. " walls, " .. tostring(l[1]) end)
try("picture from a file", function()
	local i = Instance.new("ImageLabel")
	i.Size, i.ImageTransparency, i.Image = UDim2.fromOffset(4, 4), 0.95, getcustomasset("Zeko/walls/carbon-s.jpg")
	i.Parent = Z.gui
	local t = os.clock()
	repeat task.wait(0.1) until i.IsLoaded or os.clock() - t > 5
	local l = i.IsLoaded
	i:Destroy()
	return l
end)
try("colours from a picture", function()
	local e = game:GetService("AssetService"):CreateEditableImageAsync(Content.fromUri(getcustomasset("Zeko/walls/carbon-s.jpg")))
	local s = e.Size
	e:Destroy()
	return s.X > 0
end)
try("menu place", function() return Z.gui.Parent.ClassName end)
if Z then
	local page, bad = Z.state.page, {}
	for _, p in { "home", "appearance", "player", "camera", "world", "screen", "controls", "farm", "vehicle", "speed", "settings" } do
		Z.state.page = p
		if not pcall(Z.redraw) then bad[#bad + 1] = p end
		task.wait(0.1)
	end
	Z.state.page = page
	pcall(Z.redraw)
	add(#bad == 0 and "ok   all pages open" or "BAD  pages: " .. table.concat(bad, ", "))
	local on = {}
	for id, v in Z.state.on do if v == true then on[#on + 1] = id end end
	add("Switched on:", #on > 0 and table.concat(on, ", ") or "nothing")
end
listen:Disconnect()
for _, e in errors do add("ERROR", e) end
local words = table.concat(out, "\n")
print(words)
pcall(writefile, "Zeko/check.txt", words)
local gui = Instance.new("ScreenGui")
gui.DisplayOrder, gui.IgnoreGuiInset = 300, true
local l = Instance.new("TextButton")
l.AnchorPoint, l.Position, l.Size, l.AutomaticSize = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(640, 0), Enum.AutomaticSize.Y
l.BackgroundColor3, l.TextColor3, l.TextSize, l.Font = Color3.fromRGB(12, 12, 14), Color3.new(1, 1, 1), 16, Enum.Font.Code
l.TextXAlignment, l.TextWrapped, l.Text = Enum.TextXAlignment.Left, true, words .. "\n\nMake a screenshot. Click here to close."
local pad = Instance.new("UIPadding")
pad.PaddingLeft, pad.PaddingRight, pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 20), UDim.new(0, 20), UDim.new(0, 20), UDim.new(0, 20)
pad.Parent, l.Parent = l, gui
l.Activated:Connect(function() gui:Destroy() end)
gui.Parent = Z and Z.gui.Parent or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
