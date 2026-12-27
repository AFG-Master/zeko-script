-- Zeko loader: gets the pictures that are missing, then starts the newest Zeko
local FROM = "https://raw.githubusercontent.com/AFG-Master/zeko-script/main/"
if not game:IsLoaded() then game.Loaded:Wait() end
for _, f in { "writefile", "isfile", "makefolder", "getcustomasset", "loadstring" } do
	if not getfenv()[f] then return warn("Zeko: this executor has no " .. f .. ", so Zeko can't run here.") end
end
local function get(path)
	for try = 1, 3 do
		local ok, body = pcall(game.HttpGet, game, FROM .. path)
		if ok and type(body) == "string" and #body > 100 then return body end
		task.wait(try)
	end
end
for _, d in { "Zeko", "Zeko/walls" } do pcall(makefolder, d) end
local left = 0
for _, id in { "aurora","carbon","deepsea","dunes","emerald","glacier","goldwaves","moonlight","neon","obsidian","oxblood","rosequartz","sapphire","spheres","velvet" } do
	for _, name in { id .. ".jpg", id .. "-s.jpg" } do
		local ok, there = pcall(isfile, "Zeko/walls/" .. name)
		if not (ok and there) then
			left += 1
			task.spawn(function()
				local body = get("walls/" .. name)
				if body then pcall(writefile, "Zeko/walls/" .. name, body) end
				left -= 1
			end)
		end
	end
end
local till = os.clock() + 30
while left > 0 and os.clock() < till do task.wait(0.05) end
local source = get("zeko.lua")
if not source then return warn("Zeko: no internet, or GitHub can't be reached. Try again.") end
local start, problem = loadstring(source, "=Zeko")
if not start then return warn("Zeko: " .. tostring(problem)) end
start()
