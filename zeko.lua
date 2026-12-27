-- Zeko: the menu window, and the Appearance, Player and Camera pages.
-- Edit roblox/zeko.lua, then run node tools/roblox.mjs. Themes, wallpapers and settings come from web/plan.json.
local Http, UIS, Run, Asset = game:GetService("HttpService"), game:GetService("UserInputService"), game:GetService("RunService"), game:GetService("AssetService")
local D = Http:JSONDecode([==[{"version":"1.17","sprite":"1.17-1fa18318","logo":12,"games":[{"game":1202096104,"page":{"id":"drivingempire","name":"Driving Empire","fresh":1,"pic":52},"features":[{"id":"delivery","page":"drivingempire","name":"Deliveries","does":"Teleports to each circle, loads, waits for the game's timer and delivers, again and again. Easy and Hard work without a car. Hard pays more, but outlaws can steal your boxes. Trailer brings your best truck and trailer to each pickup: more boxes, more money. The game can ban you for this.","opts":["key|Key|G","delivery|Start|start","choice|Mode|Easy,Hard","choice|Trailer|Off,On"],"tag":"New"}]}],"cell":76,"across":13,"icon":{"carfly":13,"roadster":14,"cartrick":15,"donut":16,"wheelie":17,"twowheels":18,"carhop":19,"corkscrew":20,"cardance":21,"carboost":22,"carnitro":23,"speedhold":24,"carbrake":25,"carsharp":26,"carcorner":27,"cargrip":28,"autopilot":29,"carrec":30,"carmark":31,"carwalls":32,"unstuck":33,"seatlock":34,"cardock":35,"cardash":36,"carshow":37,"panel":38,"star":39,"starred":40,"minus":41,"grow":42,"shrink":43,"down":44,"lock":45,"unlock":46,"plus":47,"close":48,"record":49,"play":50,"stop":51,"drivingempire":52},"themes":[{"id":"zeko","name":"Zeko Velvet","group":"Rich","wall":"velvet","bg":"#1e151d","w1":"#3e2c3a","w2":"#1c131b","acc":"#ff7566"},{"id":"oxblood","name":"Oxblood","group":"Rich","wall":"oxblood","bg":"#160a0c","w1":"#381418","w2":"#14080a","acc":"#ff7a6c"},{"id":"emerald","name":"Emerald","group":"Rich","wall":"emerald","bg":"#0a1713","w1":"#17382e","w2":"#091511","acc":"#e9d290"},{"id":"rose","name":"Rose Quartz","group":"Rich","wall":"rosequartz","bg":"#1f141a","w1":"#4a2c39","w2":"#1c1117","acc":"#ffb6c6"},{"id":"dusk","name":"Desert Dusk","group":"Rich","wall":"dunes","bg":"#1e1216","w1":"#48262a","w2":"#1a0f13","acc":"#ffb57d"},{"id":"black","name":"OLED Black","group":"Black","wall":"none","bg":"#000000","w1":"#000000","w2":"#000000","acc":"#f2f3f5","line":true,"set":{"opacity.0":100,"glass":false}},{"id":"obsidian","name":"Obsidian","group":"Black","wall":"obsidian","bg":"#0b0c0e","w1":"#24272c","w2":"#0a0b0d","acc":"#d3dce7"},{"id":"carbon","name":"Carbon","group":"Black","wall":"carbon","bg":"#0d0e10","w1":"#25272b","w2":"#0c0d0f","acc":"#ff7a4a"},{"id":"blackgold","name":"Black Gold","group":"Black","wall":"goldwaves","bg":"#0d0a05","w1":"#2b2110","w2":"#0b0804","acc":"#f2cb68"},{"id":"glacier","name":"Glacier","group":"Cool","wall":"glacier","bg":"#0a151d","w1":"#1a3a4b","w2":"#09131a","acc":"#a5e6fb"},{"id":"sapphire","name":"Sapphire","group":"Cool","wall":"sapphire","bg":"#0a0e20","w1":"#1a2658","w2":"#090c1c","acc":"#98baff"},{"id":"moonlight","name":"Moonlight","group":"Cool","wall":"moonlight","bg":"#0d131c","w1":"#24344a","w2":"#0b1018","acc":"#c6daf4"},{"id":"deepsea","name":"Deep Sea","group":"Cool","wall":"deepsea","bg":"#07161b","w1":"#103a46","w2":"#061318","acc":"#76e6d9"},{"id":"aurora","name":"Aurora","group":"Cool","wall":"aurora","bg":"#081418","w1":"#143640","w2":"#071114","acc":"#66f0bb"},{"id":"liquid","name":"Liquid","group":"From Future Hub","wall":"spheres","bg":"#0c0e16","w1":"#2a3147","w2":"#0a0c13","acc":"#6aaeff"},{"id":"neon","name":"Neon Circuit","group":"From Future Hub","wall":"neon","bg":"#120809","w1":"#331315","w2":"#100708","acc":"#ff6650"}],"walls":[{"id":"velvet","name":"Velvet"},{"id":"obsidian","name":"Obsidian"},{"id":"glacier","name":"Glacier"},{"id":"sapphire","name":"Sapphire"},{"id":"emerald","name":"Emerald"},{"id":"oxblood","name":"Oxblood"},{"id":"rosequartz","name":"Rose Quartz"},{"id":"moonlight","name":"Moonlight"},{"id":"dunes","name":"Desert Dusk"},{"id":"aurora","name":"Aurora"},{"id":"deepsea","name":"Deep Sea"},{"id":"carbon","name":"Carbon"},{"id":"goldwaves","name":"Gold Waves"},{"id":"spheres","name":"Spheres"},{"id":"neon","name":"Neon Circuit"}],"pages":[{"id":"home","name":"Home","pic":1,"fresh":0},{"id":"appearance","name":"Appearance","pic":2,"fresh":0},{"id":"player","name":"Player","pic":3,"fresh":0},{"id":"camera","name":"Camera","pic":4,"fresh":0},{"id":"world","name":"World","pic":5,"fresh":0},{"id":"screen","name":"Screen","pic":6,"fresh":0},{"id":"controls","name":"Controls","pic":7,"fresh":0},{"id":"farm","name":"Farm","pic":8,"fresh":1},{"id":"vehicle","name":"Vehicle","pic":9,"fresh":0},{"id":"speed","name":"Performance","pic":10,"fresh":0},{"id":"settings","name":"Settings","pic":11,"fresh":0}],"features":[{"id":"alloff","page":"home","name":"Everything off","does":"Stops every function and gives the game back. Your settings, look, Anti-AFK and the car buttons stay.","opts":["key|Key|BackSlash"],"fixed":true},{"id":"favourites","page":"home","name":"Favourites","does":"Functions you marked with the star. They work here just like on their own page.","opts":[],"fixed":true},{"id":"profiles","page":"home","name":"Settings for each game","does":"Each game remembers its own switches and values. A new game starts with what you have now. Your look, keys and favourites are the same everywhere.","opts":[],"on":true},{"id":"slots","page":"appearance","name":"My slots","does":"They keep the look only. Everything else saves by itself.","key":"]","opts":["slots|Slots|5"],"fixed":true},{"id":"theme","page":"appearance","name":"Themes","does":"Point to preview, click to keep.","opts":["gallery|Theme|themes|obsidian"],"fixed":true},{"id":"wallpaper","page":"appearance","name":"Wallpaper","does":"Goes with any theme.","opts":["gallery|Picture|walls|auto","slider|Strength|0|100|100|%","slider|Darken|0|90|15|%","slider|Zoom|100|200|100|%","choice|Motion|Still,Slow drift"],"fixed":true},{"id":"photo","page":"appearance","name":"Your own photo","does":"From your computer, a link or a Roblox image ID.","opts":["upload|Photo|image","link|Address|image"],"fixed":true},{"id":"glass","page":"appearance","name":"Liquid glass","does":"Turn it off for a flat look. Frosted blurs the game behind the menu.","opts":["choice|Style|Clear,Frosted,Dark","slider|Edge light|0|100|60|%","slider|Shine|0|100|40|%","slider|Follows mouse|0|100|70|%"],"on":true},{"id":"opacity","page":"appearance","name":"Window opacity","does":"0 keeps only the text and buttons.","opts":["slider|Opacity|0|100|86|%"],"fixed":true},{"id":"autocolor","page":"appearance","name":"Theme from picture","does":"Builds every colour from your wallpaper.","opts":["choice|Mood|Soft,Strong"]},{"id":"readable","page":"appearance","name":"Readable text","does":"Darkens bright pictures behind the text.","opts":["choice|Amount|Normal,Extra"],"on":true},{"id":"size","page":"appearance","name":"Size and spacing","does":"Menu, text and rows. The button next to the page name hides the left side.","opts":["slider|Menu size|70|120|100|%","slider|Text size|85|125|100|%","slider|Row spacing|2|18|7|px","choice|Sidebar|Full,Icons only,Hidden"],"fixed":true},{"id":"shape","page":"appearance","name":"Shape and shadow","does":"Corners and how much the window floats.","opts":["slider|Round corners|0|32|18|px","slider|Shadow|0|100|60|%"],"fixed":true},{"id":"font","page":"appearance","name":"Font","does":"For the whole menu.","opts":["choice|Font|Inter,Nunito,Montserrat"],"fixed":true},{"id":"anim","page":"appearance","name":"Opening and pill","does":"How the menu opens. Drag the pill anywhere, or hide it and use Right Shift.","opts":["choice|Style|Grow from pill,Zoom,Slide,Fade","slider|Time|0.1|1|0.4|s","choice|Pill shows|Name,Clock,FPS,Hidden"],"on":true},{"id":"speed","page":"player","name":"Walk speed","section":"Move","does":"Walk and run faster. Try another method if a game locks your speed.","opts":["key|Key|B","choice|Key mode|Press,Hold","slider|Speed|16|200|40|","choice|Method|Normal,CFrame,Velocity"]},{"id":"jump","page":"player","name":"Jump","section":"Move","does":"Jump higher. With Air jumps you can jump again while you fall. Velocity is for games that lock your jump.","opts":["key|Key|J","choice|Key mode|Press,Hold","slider|Height|7|100|20|","choice|Air jumps|Off,On","choice|Method|Normal,Velocity"]},{"id":"fly","page":"player","name":"Fly","section":"Move","does":"Look where you want to go. W A S D to move, Space for up, Q for down, Shift for faster. Try another method if a game stops you.","opts":["key|Key|F","choice|Key mode|Press,Hold","slider|Speed|10|200|50|","choice|Style|Normal,Superhero","choice|Method|Normal,Velocity,CFrame"]},{"id":"airwalk","page":"player","name":"Air walk","section":"Move","does":"Walk on air at the height you are. Jump to go a step higher, hold Q to go lower.","opts":["key|Key|X","choice|Key mode|Press,Hold"]},{"id":"noclip","page":"player","name":"Walk through walls","section":"Move","does":"Walls don't stop you, floors still do. CFrame steps through the wall, for games that keep making you solid.","opts":["key|Key|N","choice|Key mode|Press,Hold","choice|Method|Normal,CFrame"]},{"id":"water","page":"player","name":"Walk on water","section":"Move","does":"Water holds you like solid ground.","opts":["key|Key|H","choice|Key mode|Press,Hold"]},{"id":"clicktp","page":"player","name":"Click teleport","section":"Teleport and use","does":"Hold the key and click where you want to be.","opts":["key|Key|T","choice|Key mode|Hold,Press"]},{"id":"back","page":"player","name":"Back to where you died","section":"Teleport and use","does":"Takes you back to where you last stood before you died.","opts":["key|Key|Y","choice|When|I press the key,By itself"]},{"id":"instant","page":"player","name":"Instant interact","section":"Teleport and use","does":"Doors, pick-ups and other E buttons work right away, without holding. Not in games that check it.","opts":[]},{"id":"antivoid","page":"player","name":"Anti-void","section":"Protection","does":"Catches you when you fall off the map. Safe spot puts you back, Bounce throws you up again.","opts":["choice|When you fall|Safe spot,Bounce"]},{"id":"nofall","page":"player","name":"No fall damage","section":"Protection","does":"Slows you down just before you land. Works in games that look at your landing speed.","opts":[]},{"id":"shield","page":"player","name":"Kill-part shield","section":"Protection","does":"Lava, spikes and other parts that kill can't touch you. It finds them by name, so it can miss some.","opts":[]},{"id":"antifling","page":"player","name":"Anti-fling","section":"Protection","does":"Other players can't push or fling you.","opts":[]},{"id":"antiragdoll","page":"player","name":"Anti-ragdoll","section":"Protection","does":"You stay on your feet when something tries to knock you over.","opts":[]},{"id":"fov","page":"camera","name":"Field of view","does":"See more of the game around you, or less.","opts":["slider|Angle|40|120|90|°"]},{"id":"zoom","page":"camera","name":"Zoom key","does":"Look closer with a key.","opts":["key|Key|Z","choice|Key mode|Hold,Press","slider|Strength|2|10|4|x"]},{"id":"freecam","page":"camera","name":"Free camera","does":"Fly the camera while you stay where you are. Mouse to look, W A S D to move, Q and E for down and up, Shift for faster.","opts":["key|Key|G","choice|Key mode|Press,Hold","choice|Style|Fly,Circle me","slider|Speed|1|100|30|","slider|Smoothness|0|100|50|%","slider|Tilt|-45|45|0|°"]},{"id":"view","page":"camera","name":"First or third person","does":"Pick your view, also in games that lock it. Some games use their own camera and won't change.","opts":["choice|View|First,Third,Shoulder","slider|Distance|4|30|12|"]},{"id":"zoomout","page":"camera","name":"Zoom out further","does":"Scroll out much further than the game allows.","opts":["slider|Limit|100|1000|400|"]},{"id":"bright","page":"world","name":"Full bright","does":"See clearly at night and in dark places.","opts":["slider|Strength|20|100|70|%"]},{"id":"time","page":"world","name":"Time of day","does":"Pick the hour you see, only on your screen.","opts":["slider|Hour|0|24|14|h","choice|Time|Stand still,Slowly moving"]},{"id":"haze","page":"world","name":"Fog","does":"0 takes the fog away. More adds it.","opts":["slider|Amount|0|100|0|%"]},{"id":"weather","page":"world","name":"Hide rain and snow","does":"Turns off weather that blocks your view.","opts":[]},{"id":"look","page":"world","name":"Colour look","does":"Changes the mood of the whole picture.","opts":["choice|Look|Warm,Cold,Vivid,Film,Black and white","slider|Strength|10|100|70|%"]},{"id":"crosshair","page":"screen","name":"Crosshair","does":"Your own marker in the middle of the screen.","opts":["preview|Preview|crosshair","choice|Shape|Cross,Dot,Circle","slider|Size|4|40|14|","choice|Colour|White,Green,Red,Theme"]},{"id":"stats","page":"screen","name":"FPS, ping and speed","does":"A small bar. Drag it anywhere while Zeko is open.","opts":["choice|Show|All,FPS and ping,FPS","choice|Speed in|mph,km/h,studs"]},{"id":"keysview","page":"screen","name":"Key display","does":"Shows the keys you press, useful in videos. Drag it anywhere while Zeko is open.","opts":["choice|Show|Keys and mouse,Keys","slider|Size|60|160|100|%"]},{"id":"shiftlock","page":"controls","name":"Shift lock","section":"Mouse and walking","does":"Locks the mouse and turns you with the camera, also in games without it.","opts":["key|Key|V","choice|Key mode|Press,Hold"]},{"id":"autowalk","page":"controls","name":"Auto walk","section":"Mouse and walking","does":"Keeps you walking where you look. A and D steer, W or S stops it.","opts":["key|Key|U"]},{"id":"autoclick","page":"controls","name":"Auto clicker","section":"Mouse and walking","does":"Clicks where your mouse is. It waits while Zeko, a Roblox menu or a Robux window is open.","opts":["key|Key|K","choice|Key mode|Press,Hold","slider|Clicks a second|1|30|10|"]},{"id":"sensitivity","page":"controls","name":"Mouse speed","section":"Mouse and walking","does":"Each game remembers its own speed.","opts":["slider|Speed|10|300|100|%"]},{"id":"macros","page":"controls","name":"Macros","section":"Macros","does":"Do something once, give it a name, and Zeko does it again: walking, flying, driving, keys and clicks. If it gets stuck it finds a way out and remembers that place. Each game keeps its own macros. Repeat 0 goes on until you stop it.","opts":["key|Key|P","macros|Macros|macros","slider|Repeat|0|200|1|x","slider|Wait between|0|60|0|s","slider|Faster|0.5|3|1|x","choice|Way back|Walk,Teleport","choice|When you move|Pause,Stop","choice|Turn the camera|On,Off"]},{"id":"macrorec","page":"controls","name":"Record a macro","section":"Macros","does":"This key starts and stops the recording while Macros is on. What you type is never kept.","opts":["key|Key|Comma"],"fixed":true},{"id":"farm","page":"farm","name":"Farm","does":"Collect something once and it is saved here, or let Zeko find things by itself. Then it collects them for you, stays away from shops, jobs and races, and closes a game window that opens. Each game keeps its own list. Farming can get you banned in games that check for it.","opts":["key|Key|C","farm|Things|things","choice|How to move|Auto,Walk,Fly,Instant","slider|Speed|20|250|90|","choice|Save what I collect|On,Off"],"tag":"New"},{"id":"carfly","page":"vehicle","name":"Car fly","group":"Fly","short":"Fly","does":"W A S D to fly, E for up, Q for down, Shift for faster. Hold the right mouse button to steer with the mouse. Stopping it glides you down.","opts":["key|Key|Y","choice|Key mode|Press,Hold","slider|Speed|10|1000|150|","slider|Faster with Shift|1.5|5|2|x","choice|Steering|Steer,Look,Free","slider|Turn speed|30|240|100|°","slider|Climb speed|10|100|50|%","slider|Smoothness|1|10|5|","slider|Lean in turns|0|45|20|°","choice|Tilt when climbing|On,Off","choice|Through walls|Off,On"]},{"id":"roadster","page":"vehicle","name":"Roadster","group":"Fly","short":"Roadster","does":"A flying car that follows the ground and keeps its height. W A S D, E for up, Q for down, Shift for thrust. Hold the right mouse button to steer with the mouse.","opts":["key|Key|Semicolon","choice|Key mode|Press,Hold","slider|Speed|40|1000|160|","slider|Thrust with Shift|120|500|220|%","choice|Steering|Steer,Look,Free","slider|Turn speed|30|240|100|°","slider|Smoothness|1|10|5|","slider|Lean in turns|0|60|28|°","slider|Start height|0|80|0|","choice|Hold height|On,Off","choice|Float|On,Off","choice|Through walls|Off,On"]},{"id":"cartrick","page":"vehicle","name":"Car tricks","group":"Fly","short":"Tricks","does":"A roll while you fly. Hold W for a front flip, S for a back flip, A or D to pick the side.","opts":["key|Key|K"]},{"id":"donut","page":"vehicle","name":"Donut","group":"Show","short":"Donut","does":"Spins in tight circles on one spot. A or D picks the side, W and S move the circle.","opts":["key|Key|G","choice|Key mode|Press,Hold","slider|Spin speed|120|720|330|°","slider|Circle size|0|25|7|"]},{"id":"wheelie","page":"vehicle","name":"Wheelie","group":"Show","short":"Wheelie","does":"Drives on the back wheels. W A S D as always.","opts":["key|Key|Quote","choice|Key mode|Press,Hold","slider|Top speed|20|300|90|","slider|How high|12|60|30|°"]},{"id":"twowheels","page":"vehicle","name":"Two wheels","group":"Show","short":"Two wheels","does":"Drives on one side. Hold A or D when you start to pick the side.","opts":["key|Key|LeftBracket","choice|Key mode|Press,Hold","slider|Top speed|20|300|90|","slider|Lean|15|55|36|°"]},{"id":"carhop","page":"vehicle","name":"Hop and flip","group":"Show","short":"Hop","does":"Jumps off the road, flips and lands on its wheels. Front flip, S for a back flip, A or D for a roll.","opts":["key|Key|K","slider|Height|6|60|14|","choice|Trick|By your keys,Front flip,Back flip,Roll,Only hop"]},{"id":"corkscrew","page":"vehicle","name":"Corkscrew","group":"Show","short":"Corkscrew","does":"A big jump that turns and rolls at the same time. A or D picks the side.","opts":["key|Key|Backquote","slider|Height|12|80|22|","slider|Rolls|1|3|1|"]},{"id":"cardance","page":"vehicle","name":"Car dance","group":"Show","short":"Dance","does":"Bounces and rocks to a beat, like a lowrider. You can drive slowly too.","opts":["key|Key|Minus","choice|Key mode|Press,Hold","slider|Beats a minute|60|180|110|"]},{"id":"carboost","page":"vehicle","name":"Boost","group":"Drive","short":"Boost","does":"Hold the gas and the car keeps getting faster, up to your top speed. In the air you fly faster.","opts":["key|Key|B","choice|Key mode|Press,Hold","slider|Top speed|50|1500|450|","slider|Acceleration|10|400|70|"]},{"id":"carnitro","page":"vehicle","name":"Nitro","group":"Drive","short":"Nitro","does":"A burst of speed while you hold the button. Together with Boost it goes over your top speed.","opts":["key|Key|LeftShift","choice|Key mode|Hold,Press","slider|Power|120|400|200|%"]},{"id":"speedhold","page":"vehicle","name":"Cruise","group":"Drive","short":"Cruise","does":"Keeps the speed you have. W takes it faster, S or Space stops it.","opts":["key|Key|Equals"]},{"id":"carbrake","page":"vehicle","name":"Strong brakes","group":"Drive","short":"Brakes","does":"Stops the car fast, also in the air. It can help when you reverse too.","opts":["key|Key|Space","choice|Key mode|Hold,Press","choice|When you reverse|Off,On"]},{"id":"carsharp","page":"vehicle","name":"Sharp turns","group":"Drive","short":"Sharp turns","does":"Turns tighter and slides less wide.","opts":["slider|Strength|10|100|50|%","slider|Softness|1|10|5|"]},{"id":"carcorner","page":"vehicle","name":"Corner brake","group":"Drive","short":"Corner brake","does":"Slows down when you take a tight turn too fast.","opts":["slider|Corner speed|40|400|120|"]},{"id":"cargrip","page":"vehicle","name":"Better handling","group":"Drive","short":"Handling","does":"Grip stops sideways sliding, Steering help stops spin-outs, Stability stops rolling and bouncing.","opts":["choice|Grip|On,Off","choice|Steering help|On,Off","choice|Stability|On,Off"]},{"id":"autopilot","page":"vehicle","name":"Autopilot","group":"Autopilot","short":"Autopilot","does":"Drives your route. 0 means no limit.","opts":["key|Key|P","routes|Routes|routes","choice|Speed|As recorded,Fixed","slider|Faster|0.5|4|1|x","slider|Fixed speed|20|1000|150|","slider|Speed limit|0|1000|0|","choice|At the end|Stop,Loop,Back and forth","choice|Way back|Drive,Teleport","choice|Direction|Forward,Backward","slider|Wait at the end|0|60|0|s","slider|Loops|0|200|0|","slider|Minutes|0|240|0|","choice|When you drive|Stop,Pause,Ignore","slider|Carry on after|1|10|2|s","choice|Through walls|On,Off","choice|Route line|Off,On"]},{"id":"carrec","page":"vehicle","name":"Record a route","group":"Autopilot","short":"Record","does":"Click, drive, and click again to save.","opts":["key|Key|Comma"]},{"id":"carmark","page":"vehicle","name":"Stops on the route","group":"Autopilot","short":"Mark a stop","does":"Mark a place while you record. The autopilot stops there and can press the nearest E button.","opts":["key|Key|Period","slider|Stop for|0|30|3|s","choice|Press E|On,Off","slider|Reach|5|60|20|"]},{"id":"carwalls","page":"vehicle","name":"Drive through walls","group":"Help","short":"Walls","does":"Walls and buildings let the car through, the road stays solid.","opts":["key|Key|J","choice|Key mode|Press,Hold"]},{"id":"unstuck","page":"vehicle","name":"Unstuck","group":"Help","short":"Unstuck","does":"Lifts the car a little and sets it level. Stuck inside something? It comes out on top.","opts":["key|Key|U","choice|When upside down|Only the button,By itself"]},{"id":"seatlock","page":"vehicle","name":"Seat lock","group":"Help","short":"Seat lock","does":"The jump key can't throw you out of the car. The game's own exit still works.","opts":[]},{"id":"cardock","page":"vehicle","name":"Car buttons","group":"On the screen","short":"Car buttons","does":"Sit in a car and a Start flying button comes up. Click it and the other buttons follow. Open the lock on the bar, then click a button to change its key, its size or what it does.","opts":["slider|Size|60|160|100|%"],"on":true},{"id":"cardash","page":"vehicle","name":"Speed display","group":"On the screen","short":"Speed","does":"Speed, gear, height and what is running. Drag it while the menu is open.","opts":["choice|Speed in|mph,km/h,studs"]},{"id":"fpscap","page":"speed","name":"FPS limit","does":"Lower means less heat and a longer battery. Your screen may not show more than 60 or 120.","opts":["slider|Limit|30|240|120|"]},{"id":"background","page":"speed","name":"Rest in the background","does":"Lowers the FPS while you use another app, so the computer stays cool.","opts":["slider|FPS|5|60|15|"]},{"id":"presets","page":"speed","name":"Fewer effects","does":"Turns off shadows, blur, glow and waves. Strong hides particles and trails too. It doesn't give more FPS in every game.","opts":["choice|Level|Light,Strong"]},{"id":"afk","page":"settings","name":"Anti-AFK","does":"Roblox kicks you after about 20 minutes of standing still. This stops that.","opts":[]}]}]==])
for _, g in D.games do if g.game == game.GameId then -- a page only this game has, right under Home
	for i, p in D.pages do if p.id == "home" then table.insert(D.pages, i + 1, g.page) break end end
	for _, f in g.features do D.features[#D.features + 1] = f end
end end
local genv = getgenv()
if genv.Zeko then pcall(genv.Zeko.stop) end

local ROOT, alive, conns = "Zeko/", true, {}
local function on(signal, f) local c = signal:Connect(f) conns[#conns + 1] = c return c end
for _, d in { "Zeko", "Zeko/walls", "Zeko/photos" } do pcall(makefolder, d) end
local function has(path) local ok, r = pcall(isfile, path) return ok and r end

---------------------------------------------------------------- settings
local themes, walls, feats, PAGE = {}, {}, {}, {}
for _, t in D.themes do themes[t.id] = t end
for _, w in D.walls do walls[w.id] = w end
for _, f in D.features do
	feats[f.id] = f
	if f.page == "appearance" then PAGE[#PAGE + 1] = f.id end -- slots and Start look only touch these
	f.o = {}
	for i, text in f.opts do
		local p = string.split(text, "|")
		local o = { type = p[1], name = p[2] }
		if o.type == "slider" then
			o.min, o.max, o.def, o.unit = tonumber(p[3]), tonumber(p[4]), tonumber(p[5]), p[6] or ""
			o.step = o.max <= 1 and 0.05 or (o.max > 24 or o.unit == "px") and 1 or 0.5
		elseif o.type == "choice" then
			o.list = string.split(p[3], ",")
			o.def = o.list[1]
		elseif o.type == "key" then
			o.def = p[3]
		else
			o.source, o.def = p[3], p[4]
		end
		f.o[i] = o
	end
end

local saveAt, saveNow
local S = { on = {}, val = {}, slots = { false, false, false, false, false }, at = {}, per = {}, fav = {}, page = "appearance", open = "slots", edit = false }
do
	local ok, saved = pcall(function() return Http:JSONDecode(readfile(ROOT .. "look.json")) end)
	if ok and type(saved) == "table" then for k in S do if type(saved[k]) == type(S[k]) or saved[k] ~= nil and (k == "open" or k == "edit") then S[k] = saved[k] end end S.pos, S.pill = saved.pos, saved.pill end
	for i = 1, 5 do if type(S.slots[i]) ~= "table" then S.slots[i] = false end end
	if S.edit and not S.slots[S.edit.i] then S.edit = false end
	-- Each game has its own switches and values. The look, the keys and the favourites are the same everywhere
	local GAME, SAME = tostring(game.GameId), { appearance = true, settings = true, home = true }
	local function each(what) for id, f in feats do if not SAME[f.page] and id ~= "sensitivity" then what(id, f) end end end
	local mine = S.per[GAME]
	if type(mine) == "table" and mine[1] ~= nil then mine = { mouse = mine } S.per[GAME] = mine end -- how 1.10 kept the mouse speed
	if S.on.profiles ~= false and type(mine) == "table" and type(mine.on) == "table" and type(mine.val) == "table" then
		each(function(id, f)
			S.on[id] = mine.on[id]
			for i, o in f.o do if o.type ~= "key" then local k = id .. "." .. i - 1 S.val[k] = mine.val[k] end end
		end)
	end
	local function keep()
		if S.on.profiles == false then return end
		local g = type(S.per[GAME]) == "table" and S.per[GAME] or {}
		g.on, g.val, S.per[GAME] = {}, {}, g
		each(function(id, f)
			g.on[id] = S.on[id]
			for i, o in f.o do if o.type ~= "key" then local k = id .. "." .. i - 1 g.val[k] = S.val[k] end end
		end)
	end
	function saveNow() saveAt = nil pcall(function() keep() writefile(ROOT .. "look.json", Http:JSONEncode(S)) end) end
end
local function save() saveAt = os.clock() + 0.4 end

local photos, photoSet = {}, {}
local function validWall(v) return v == "auto" or v == "none" or walls[v] ~= nil or photoSet[v] ~= nil or (type(v) == "string" and v:match("^id:%d+$") ~= nil) end
-- A theme can bring its own starting values (OLED Black: solid and flat). What you set yourself always wins
local function brings() return (themes[S.val["theme.0"]] or themes.obsidian).set or {} end
local function val(id, i)
	local o, v = feats[id].o[i + 1], S.val[id .. "." .. i]
	if v == nil then v = id ~= "theme" and brings()[id .. "." .. i] end
	if v == nil or v == false then return o.def end
	if o.type == "choice" and not table.find(o.list, v) then return o.def end
	if o.type == "slider" and not (type(v) == "number" and v >= o.min and v <= o.max) then return o.def end
	if o.type == "key" and not pcall(function() return Enum.KeyCode[v] end) then return o.def end
	if o.source == "themes" and not themes[v] then return o.def end
	if o.source == "walls" and not validWall(v) then return o.def end
	return v
end
local function isOn(id) local f = feats[id] if f.fixed then return true end local v = S.on[id] if v == nil then v = brings()[id] end if v == nil then return f.on == true end return v end
local function put(id, i, v) S.val[id .. "." .. i] = v end

---------------------------------------------------------------- the look, worked out from the settings
local rgb, WHITE, BLACK = Color3.fromRGB, Color3.new(1, 1, 1), Color3.new(0, 0, 0)
local function mix(a, b, k) return a:Lerp(b, 1 - k) end -- k of a, the rest b
local function hsl(h, s, l) local v = l + s * math.min(l, 1 - l) return Color3.fromHSV(h / 360 % 1, v == 0 and 0 or 2 * (1 - l / v), v) end
local FONTS = { Inter = { "rbxassetid://12187365364", 1.21 }, Nunito = { "rbxasset://fonts/families/Nunito.json", 1.364 }, Montserrat = { "rbxasset://fonts/families/Montserrat.json", 1.219 } }
local W = Enum.FontWeight
local WEIGHT = { normal = W.Regular, medium = W.Medium, semi = W.SemiBold, bold = W.Bold }
local L = { ink = rgb(248, 247, 248), dim = rgb(204, 199, 204), white = WHITE }
local peek, turn, binds, rowBinds = nil, 0, {}, {}
local into = binds
local function bind(f) into[#into + 1] = f f() end
local function v(id, i) if peek then local x = peek.v[id .. "." .. i] if x ~= nil then return x end end return val(id, i) end
local function lit(id) if peek then local x = peek.o[id] if x ~= nil then return x end end return isOn(id) end
local function theme() return themes[v("theme", 0)] or themes.obsidian end
local function wallId() local w = v("wallpaper", 0) if w == "auto" or not validWall(w) then return theme().wall end return w end
local contents = {}
local function picture(id, small)
	if id == "none" then return "" end
	if id:sub(1, 3) == "id:" then return "rbxassetid://" .. id:sub(4) end
	local file = photoSet[id] or ROOT .. "walls/" .. id .. (small and "-s" or "") .. ".jpg"
	if not contents[file] then local ok, r = pcall(getcustomasset, file) contents[file] = ok and r or nil end
	return contents[file] or ""
end

-- Brightness, the strongest colour and the main background colour of a picture
local facts = {}
local function read(id)
	if facts[id] ~= nil then return facts[id] end
	local ok, r = pcall(function()
		local image = Asset:CreateEditableImageAsync(Content.fromUri(picture(id, true)))
		local size = image.Size
		local b = image:ReadPixelsBuffer(Vector2.zero, size)
		image:Destroy()
		local bins, area, top, lum = table.create(24, 0), table.create(24, 0), {}, 0
		for y = 0, 59 do for x = 0, 95 do
			local at = (math.floor((y + 0.5) / 60 * size.Y) * size.X + math.floor((x + 0.5) / 96 * size.X)) * 4
			local r, g, bl = buffer.readu8(b, at) / 255, buffer.readu8(b, at + 1) / 255, buffer.readu8(b, at + 2) / 255
			local hi, lo = math.max(r, g, bl), math.min(r, g, bl)
			local s, l = hi - lo, 0.2126 * r + 0.7152 * g + 0.0722 * bl
			lum += l
			top[#top + 1] = l
			if s > 0.06 then
				local h = hi == r and ((g - bl) / s + 6) % 6 or hi == g and (bl - r) / s + 2 or (r - g) / s + 4
				local k = math.floor(h * 4) % 24 + 1
				bins[k] += s * hi / 4
				area[k] += 1
			end
		end end
		table.sort(top)
		local best, wide = 1, 1
		for k = 2, 24 do if bins[k] > bins[best] then best = k end if area[k] > area[wide] then wide = k end end
		return { bright = top[math.floor(#top * 0.9)], hue = bins[best] > 1.5 and (best - 1) * 15 + 7 or nil, base = (wide - 1) * 15 + 7 }
	end)
	facts[id] = ok and r or false
	return facts[id]
end

local function runBinds() for _, f in binds do f() end for _, f in rowBinds do f() end end
local function own(t) return { bg = t.bg, w1 = t.w1, w2 = t.w2, acc = t.acc } end
local function slotOwn(l) return own(themes[l.v["theme.0"]] or themes.obsidian) end
local view = workspace.CurrentCamera.ViewportSize
local function apply()
	turn += 1
	local me, t, w, glass = turn, theme(), wallId(), lit("glass")
	local hide = w == "none"
	L.glass, L.wall, L.theme = glass, w, t
	L.wallA, L.zoom, L.drift = hide and 0 or v("wallpaper", 1) / 100, v("wallpaper", 3) / 100, v("wallpaper", 4) == "Slow drift" and not hide
	L.op = v("opacity", 0) / 100
	L.style = v("glass", 0)
	L.edge, L.shine, L.live = glass and v("glass", 1) / 100 or 0, glass and v("glass", 2) / 100 or 0, glass and v("glass", 3) / 100 or 0
	L.line = t.line == true and not glass -- OLED: black parts with thin edges instead of grey ones
	L.glow = glass and L.edge * 0.32 or L.line and 0.42 or 0
	if not L.hold then L.ui = v("size", 0) / 100 end
	L.ts, L.gap, L.icons = v("size", 1) / 100, v("size", 2), v("size", 3) == "Icons only"
	L.hide = v("size", 3) == "Hidden"
	L.r, L.sh, L.font = v("shape", 0), v("shape", 1) / 100, FONTS[v("font", 0)]
	local dark = v("wallpaper", 2) / 100 + (glass and L.style == "Dark" and 0.25 or 0)
	local c = {}
	for k, x in own(t) do c[k] = Color3.fromHex(x) end
	local function paint()
		L.bg, L.w1, L.w2, L.acc, L.dark = c.bg, c.w1, c.w2, c.acc, math.min(0.94, dark)
		L.onacc = Color3.new(c.acc.R * 0.15, c.acc.G * 0.15, c.acc.B * 0.15)
		runBinds()
	end
	local auto, readable = lit("autocolor"), lit("readable")
	if hide or not (auto or readable) then return paint() end
	if facts[w] == nil then
		paint()
		task.spawn(function() read(w) if alive and me == turn then apply() end end)
		return
	end
	local f = facts[w]
	if not f then
		if readable then dark = math.max(dark, 0.4) end -- this picture can't be read, so stay on the safe side
		return paint()
	end
	if readable then local goal = v("readable", 0) == "Extra" and 0.16 or 0.3 dark = math.max(dark, 1 - goal / math.max(goal, f.bright)) end
	if auto then
		local strong, b = v("autocolor", 0) == "Strong", f.base
		local k = f.hue == nil and 0 or strong and 1.5 or 1
		c = { bg = hsl(b, 0.26 * k, 0.06), w1 = hsl(b, 0.34 * k, strong and 0.25 or 0.2), w2 = hsl(b, 0.28 * k, 0.05), acc = f.hue == nil and Color3.fromHex("#e6e9ee") or hsl(f.hue, strong and 0.95 or 0.8, strong and 0.68 or 0.78) }
	end
	paint()
end

apply() -- once with nothing drawn yet, so every part starts with the right values

---------------------------------------------------------------- building blocks. Nothing here has a fixed colour, corner or text size
local function make(class, parent, props)
	local o = Instance.new(class)
	if o:IsA("GuiObject") then o.BorderSizePixel = 0 o.BackgroundTransparency = 1 end
	if o:IsA("GuiButton") then o.AutoButtonColor = false end
	if o:IsA("TextButton") then o.Text = "" end
	for k, x in props or {} do o[k] = x end
	o.Parent = parent
	return o
end
local px, dim = UDim2.fromOffset, UDim2.new
local function corner(p, k)
	local c = make("UICorner", p)
	if type(k) == "number" then bind(function() c.CornerRadius = UDim.new(0, L.r * k) end) else c.CornerRadius = k end
	return c
end
local FULL = UDim.new(0.5, 0)
local function alphas(...) -- place, how strong, place, how strong
	local list, out = { ... }, {}
	for i = 1, #list, 2 do out[#out + 1] = NumberSequenceKeypoint.new(list[i], 1 - math.clamp(list[i + 1], 0, 1)) end
	return NumberSequence.new(out)
end
local function shadow(p, inset, y, blur, alpha, colour)
	local s = make("UIShadow", p, { Inset = inset, Offset = px(0, y), BlurRadius = UDim.new(0, blur), ShowBehindParent = false })
	bind(function() local a, c = alpha(), colour and colour() or WHITE s.Enabled = a > 0.004 s.Transparency = 1 - math.clamp(a, 0, 1) s.Color = c end)
	return s
end
local function stroke(p, thick) return make("UIStroke", p, { Thickness = thick or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, BorderStrokePosition = Enum.BorderStrokePosition.Inner, Color = WHITE }) end

-- Movement with the site's own curves
local function bezier(x1, y1, x2, y2)
	local function at(a, b, t) return ((1 - 3 * b + 3 * a) * t + (3 * b - 6 * a)) * t * t + 3 * a * t end
	return function(x) local lo, hi = 0, 1 for _ = 1, 18 do local m = (lo + hi) / 2 if at(x1, x2, m) < x then lo = m else hi = m end end return at(y1, y2, (lo + hi) / 2) end
end
local OPEN, CLOSE, SOFT = bezier(0.2, 0.9, 0.25, 1.04), bezier(0.5, 0, 0.7, 0.3), bezier(0.2, 0.9, 0.3, 1)
local moves = {}
local function move(key, time, curve, step, done) moves[key] = { from = os.clock(), time = math.max(time, 0.001), curve = curve, step = step, done = done } step(0) end
on(Run.RenderStepped, function()
	for key, m in moves do
		local t = math.min(1, (os.clock() - m.from) / m.time)
		m.step(t >= 1 and 1 or m.curve(t))
		if t >= 1 and moves[key] == m then moves[key] = nil if m.done then m.done() end end
	end
end)

-- One surface for every part: acc = coloured glass, soft = grey glass, box = field, row, edit, none
local function surface(f, k, mode)
	corner(f, k)
	local shine = make("Frame", f, { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BackgroundTransparency = 0, ZIndex = 0 })
	corner(shine, k)
	local grad, line = make("UIGradient", shine, { Rotation = 90 }), stroke(f)
	local kind = function() return type(mode) == "function" and mode() or mode end
	shadow(f, true, 1.5, 1, function() local m = kind() return m == "none" and 0 or L.edge * (m == "acc" and 0.8 or 0.34) end)
	shadow(f, true, -1, 1, function() return kind() == "acc" and L.edge * 0.25 or 0 end)
	shadow(f, false, 3, 14, function() return kind() == "acc" and L.glow or 0 end, function() return L.acc end)
	local over = 0
	local function draw()
		local m = kind()
		shine.Visible = L.glass and m ~= "none"
		if m == "acc" then
			f.BackgroundColor3, f.BackgroundTransparency = L.acc, L.glass and 0.65 or 0
			grad.Transparency = alphas(0, 0.05 + L.shine * 0.5, 0.34, 0, 1, L.shine * 0.14)
			line.Color, line.Transparency = L.acc, L.glass and 1 - (0.25 + L.edge * 0.5) or 1
			return
		end
		local colour, alpha, border = WHITE, 0.09, 0
		if m == "box" then colour, alpha, border = BLACK, 0.3, 0.12
		elseif m == "row" then colour, alpha, border = mix(L.bg, BLACK, 0.72), 0.76, 0.05
		elseif m == "edit" then colour, alpha = mix(L.acc, L.bg, 0.2), 1
		elseif m == "none" then alpha = 0 end
		if L.line and m ~= "none" then colour, alpha, border = BLACK, 1, m == "row" and 0.13 or m == "edit" and 0.4 or 0.2 end
		border += over * (m == "row" and 0.1 or 0.3)
		f.BackgroundColor3, f.BackgroundTransparency = colour, 1 - alpha
		grad.Transparency = m == "row" and alphas(0, L.shine * 0.1, 0.95, 0, 1, 0) or alphas(0, L.shine * 0.28, 0.55, 0, 1, 0)
		line.Color, line.Transparency = WHITE, m == "none" and 1 or 1 - math.min(1, border + L.edge * 0.12)
	end
	bind(draw)
	if mode == "row" or f:IsA("GuiButton") then -- the edge lights up softly under the mouse
		local function hover(to)
			if not L.line and over == 0 then return end
			local from = over
			move(line, 0.16, SOFT, function(k) if f.Parent then over = from + (to - from) * k draw() end end)
		end
		f.MouseEnter:Connect(function() hover(1) end)
		f.MouseLeave:Connect(function() hover(0) end)
	end
	return f, shine
end

local function text(parent, size, weight, colour, props)
	local l = make("TextLabel", parent, { TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 2 })
	for k, x in props or {} do l[k] = x end
	local soft = make("UIShadow", l, { Mode = Enum.ApplyShadowMode.Text, Color = BLACK, BlurRadius = UDim.new(0, 6), Offset = px(0, 1) })
	bind(function()
		l.FontFace = Font.new(L.font[1], WEIGHT[weight])
		l.TextSize = size * L.ts * L.font[2]
		l.TextColor3 = type(colour) == "function" and colour() or L[colour]
		local c = l.TextColor3
		soft.Enabled, soft.Transparency = L.op < 0.7 and c.R * 0.3 + c.G * 0.59 + c.B * 0.11 > 0.4, 1 - (1 - L.op) * 0.95 -- dark text sits on a bright button: a shadow only smudges it
	end)
	return l
end
local AUTO = Enum.AutomaticSize
local function list(p, gap, sideways, props)
	local l = make("UIListLayout", p, { SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = sideways and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical, VerticalAlignment = sideways and Enum.VerticalAlignment.Center or Enum.VerticalAlignment.Top, Padding = UDim.new(0, gap) })
	for k, x in props or {} do l[k] = x end
	return l
end
local function onTint(mode) return function() if mode() ~= "acc" then return L.ink end return L.glass and WHITE or L.onacc end end

-- Clicks. While you type, Roblox swallows the first click outside the field, so that click is passed on here
local clicks, clickedAt = setmetatable({}, { __mode = "k" }), 0
local function press(b, f)
	clicks[b] = f
	b.Activated:Connect(function() clickedAt = os.clock() f() end)
end
local INSET = game:GetService("GuiService"):GetGuiInset().Y
local function under(o, m)
	local p, z = o.AbsolutePosition, o.AbsoluteSize
	return m.X >= p.X and m.Y - INSET >= p.Y and m.X < p.X + z.X and m.Y - INSET < p.Y + z.Y
end
local function shown(o, m, top)
	while o ~= top do
		if not o or o:IsA("GuiObject") and not o.Visible or o:IsA("ScrollingFrame") and not under(o, m) then return false end
		o = o.Parent
	end
	return true
end
local function passClick(box, top)
	local from = os.clock()
	Run.RenderStepped:Wait() -- the position is one frame late
	Run.RenderStepped:Wait()
	local m = UIS:GetMouseLocation()
	if not alive or under(box.Parent, m) then return end
	box:ReleaseFocus()
	task.delay(0.12, function()
		if not alive or clickedAt >= from then return end
		local best, area
		for b in clicks do
			local a = b.AbsoluteSize.X * b.AbsoluteSize.Y
			if (not area or a < area) and under(b, m) and shown(b, m, top) then best, area = b, a end
		end
		if best then clickedAt = os.clock() clicks[best]() end
	end)
end

-- A button with words. Its width follows the text
local function chip(parent, words, o, click)
	local mode = type(o.mode) == "function" and o.mode or function() return o.mode or "soft" end
	local b = make("TextButton", parent, { Size = px(0, o.h or 38), AutomaticSize = AUTO.X, LayoutOrder = o.order or 0 })
	surface(b, o.k or 0.55, mode)
	local l = text(b, o.size or 14, o.weight or "medium", onTint(mode), { Text = words, AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0) })
	make("UIPadding", l, { PaddingLeft = UDim.new(0, o.pad or 12), PaddingRight = UDim.new(0, o.pad or 12) })
	press(b, click)
	return b, l
end
local function tagOn(parent, words, order)
	local f = make("Frame", parent, { AutomaticSize = AUTO.X, LayoutOrder = order, ZIndex = 2 })
	bind(function() f.Size = px(0, math.round(18 * L.ts)) end)
	surface(f, 0.39, "acc")
	local l = text(f, 13, "semi", onTint(function() return "acc" end), { Text = words, AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0) })
	make("UIPadding", l, { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) })
end
local function field(parent, k, hint, props)
	local f = make("Frame", parent, props)
	surface(f, k, "box")
	local b = make("TextBox", f, { Size = dim(1, -28, 1, 0), Position = px(14, 0), ClearTextOnFocus = false, PlaceholderText = hint, Text = "", TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants = true, ZIndex = 2 })
	bind(function() b.FontFace = Font.new(L.font[1], W.Regular) b.TextSize = 16 * L.ts * L.font[2] b.TextColor3, b.PlaceholderColor3 = L.ink, L.dim end)
	return f, b
end

---------------------------------------------------------------- window
local gui = make("ScreenGui", nil, { Name = "Zeko", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 200, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
local veil = make("CanvasGroup", gui, { Size = UDim2.fromScale(1, 1), Visible = false })
local stage = make("Frame", gui, { AnchorPoint = Vector2.new(0.5, 0.5), Active = true })
local stageScale = make("UIScale", stage)
make("TextButton", stage, { Modal = true, Size = px(0, 0) }) -- frees the mouse while the menu is open
local big, grow, lift, shift = false, 1, 0, 0
local winW, winH, scale = 900, 640, 1
local spriteFile = ROOT .. "icons-" .. D.sprite .. ".png"
pcall(function() writefile(spriteFile, (base64decode or crypt and (crypt.base64decode or crypt.base64 and crypt.base64.decode) or base64_decode)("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")) end)
local sprite = getcustomasset(spriteFile)
local function icon(parent, n, size, props)
	local i = make("ImageLabel", parent, { Image = sprite, ImageRectSize = Vector2.new(D.cell, D.cell), ImageRectOffset = Vector2.new(D.cell * ((n - 1) % D.across), D.cell * ((n - 1) // D.across)), Size = px(size, size), ZIndex = 2 })
	for k, x in props or {} do i[k] = x end
	return i
end
local function home() -- the middle of the window. The top edge, with the buttons, always stays on the screen
	local p, half = not big and S.pos or { 0.5, 0.5 }, winH * scale / 2 / view.Y
	return math.clamp(p[1], 0.1, 0.9), math.clamp(p[2], math.min(half, 0.5), half + 0.9)
end
local function place()
	stageScale.Scale = scale * grow
	local x, y = home()
	stage.Position = dim(x, shift, y, lift)
end

local back = make("Frame", stage, { Size = UDim2.fromScale(1, 1) })
corner(back, 1)
shadow(back, false, 30, 70, function() return L.sh * L.op end, function() return BLACK end)
local fill = make("CanvasGroup", stage, { Size = UDim2.fromScale(1, 1) })
corner(fill, 1)
local base = make("Frame", fill, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = WHITE })
local baseGrad = make("UIGradient", base, { Rotation = 60 })
local wallSmall = make("ImageLabel", fill, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ScaleType = Enum.ScaleType.Crop, ZIndex = 2 })
local wall = make("ImageLabel", fill, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ScaleType = Enum.ScaleType.Crop, ZIndex = 3 })
local darkness = make("Frame", fill, { Size = UDim2.fromScale(1, 1), ZIndex = 4 })
local gleam = make("CanvasGroup", stage, { Size = UDim2.fromScale(1, 1), ZIndex = 2 })
corner(gleam, 1)
local streak = make("Frame", gleam, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = WHITE })
local streakGrad = make("UIGradient", streak, { Rotation = 28 })
local spot = make("Frame", gleam, { AnchorPoint = Vector2.new(0.5, 0.5), Size = px(840, 840), BackgroundTransparency = 0, BackgroundColor3 = WHITE, ZIndex = 2 })
local spotGrad = make("UIGradient", spot, { Type = Enum.GradientType.Radial })
local rim = make("Frame", stage, { Size = UDim2.fromScale(1, 1), ZIndex = 2 })
corner(rim, 1)
local rimLine = stroke(rim)
shadow(rim, true, 1.5, 0, function() return L.edge * 0.6 * math.min(1, L.op * 2) end)
local rimLive = make("Frame", stage, { Size = UDim2.fromScale(1, 1), ZIndex = 3 })
corner(rimLive, 1)
local liveLine = stroke(rimLive, 2)
local liveGrad = make("UIGradient", liveLine, { Type = Enum.GradientType.Radial })
local function wallSpot(t)
	local z, x, y = L.zoom, 0, 0
	if L.drift then local k = (1 - math.cos(t * math.pi / 40)) / 2 z, x, y = z * (1.08 + 0.12 * k), -0.025 + 0.055 * k, -0.02 + 0.045 * k end
	for _, i in { wall, wallSmall } do i.Size = UDim2.fromScale(z, z) i.Position = UDim2.fromScale(0.5 + x * z, 0.5 + y * z) end
end
bind(function()
	local fit = math.min(1, view.X * 0.9 / 900, view.Y * 0.92 / 640)
	scale = fit * L.ui
	winW, winH = 900, 640
	if big then scale = L.ui winW, winH = view.X * 0.96 / scale, (view.Y - 90) / scale end
	stage.Size = px(winW, winH)
	place()
	fill.GroupTransparency = 1 - L.op
	baseGrad.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, L.w1), ColorSequenceKeypoint.new(0.55, L.w2), ColorSequenceKeypoint.new(1, L.w2) })
	local small, full = picture(L.wall, true), picture(L.wall)
	if wall.Image ~= full then wall.Image, wallSmall.Image = full, small end
	wall.ImageTransparency, wallSmall.ImageTransparency = 1 - L.wallA, 1 - L.wallA
	wallSmall.Visible = L.wallA > 0 and not wall.IsLoaded
	wallSpot(os.clock())
	darkness.BackgroundColor3, darkness.BackgroundTransparency = mix(L.bg, BLACK, 0.7), 1 - L.dark
	local seen = math.min(1, L.op * 2)
	gleam.GroupTransparency = 1 - seen
	gleam.Visible = L.glass
	streakGrad.Transparency = alphas(0, L.shine * 0.34, 0.28, 0, 0.64, 0, 0.78, L.shine * 0.12, 0.9, 0, 1, 0)
	spotGrad.Transparency = alphas(0, L.live * 0.13, 0.7, 0, 1, 0)
	rimLine.Transparency = 1 - (L.line and 0.2 or L.edge * 0.42)
	rimLive.Visible = L.live > 0
	liveLine.Color = mix(L.acc, WHITE, 0.35)
	liveGrad.Transparency = alphas(0, L.live * seen, 0.75, 0, 1, 0)
	liveGrad.Scale = 340 / (winW / 2)
end)
on(wall:GetPropertyChangedSignal("IsLoaded"), function() wallSmall.Visible = L.wallA > 0 and not wall.IsLoaded end)

-- Frosted: Roblox can only blur the whole game, so it does that while the menu is open
local isShut = false
local frost = make("BlurEffect", nil, { Name = "Zeko", Size = 0, Enabled = false })
local function frosted()
	local size = L.glass and L.style == "Frosted" and not isShut and 18 or 0
	if size == frost:GetAttribute("to") then return end
	frost:SetAttribute("to", size)
	local from = frost.Size
	frost.Enabled = true
	move("frost", 0.3, SOFT, function(k) frost.Size = from + (size - from) * k end, function() frost.Enabled = size > 0 end)
end
bind(frosted)

local side = make("Frame", stage, { Position = px(9, 9), ZIndex = 4 })
corner(side, 0.7)
local sideShine = make("Frame", side, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = WHITE, ZIndex = 0 })
corner(sideShine, 0.7)
local sideGrad, sideLine = make("UIGradient", sideShine, { Rotation = 90 }), stroke(side)
shadow(side, false, 8, 20, function() return L.sh * 0.45 * L.op end, function() return BLACK end)
local body = make("Frame", stage, { ZIndex = 4 })
local column = 190
-- Hidden: the window is one piece. The button next to the title brings the left side back
do
	local now
	local function lay(x) body.Position, body.Size = px(x + 6, 14), dim(1, -x - 20, 1, -26) end
	bind(function()
		local away = L.hide
		column = away and 9 or L.icons and 78 or 60 + 130 * L.ts
		side.Size = dim(0, column - 18, 1, -18)
		-- Glass off: dark and see-through like the rows, so the theme's picture shows. Solid black themes stay black
		side.BackgroundColor3, side.BackgroundTransparency = L.glass and L.bg or L.line and BLACK or mix(L.bg, BLACK, 0.72), 1 - (L.glass and 0.58 or L.line and 1 or 0.5) * L.op -- goes away with the window
		sideShine.Visible = L.glass
		sideGrad.Transparency = alphas(0, (0.03 + L.shine * 0.2) * L.op, 1, 0.04 * L.op)
		sideLine.Transparency = 1 - (L.line and 0.13 or L.edge * 0.42) * math.min(1, L.op * 2)
		if now == nil or now == column then now = column side.Visible = not away return lay(column) end
		local from, to = now, column
		now = to
		if away then side.Visible = false end
		move("side", 0.24, SOFT, function(k) lay(from + (to - from) * k) end, function() side.Visible = not L.hide end)
	end)
end
local title = text(body, 22, "semi", "ink")
local _, search = field(body, 0.66, "Search", { AnchorPoint = Vector2.new(1, 0), Position = dim(1, -88, 0, 0), Size = px(240, 44) })
local editBar = make("Frame", body, { Position = px(0, 56), Size = dim(1, 0, 0, 56), Visible = false })
local rows = make("ScrollingFrame", body, { ScrollBarThickness = 0, CanvasSize = px(0, 0), AutomaticCanvasSize = AUTO.Y, ScrollingDirection = Enum.ScrollingDirection.Y, VerticalScrollBarInset = Enum.ScrollBarInset.None, ElasticBehavior = Enum.ElasticBehavior.Never })
local rowList = list(rows, 7)
bind(function() rowList.Padding = UDim.new(0, L.gap) end)

---------------------------------------------------------------- short messages
local toast = make("Frame", gui, { AnchorPoint = Vector2.new(0.5, 1), Position = dim(0.5, 0, 1, -34), Size = px(0, 44), AutomaticSize = AUTO.X, Visible = false, ZIndex = 9 })
corner(toast, 0.72)
local toastLine, toastText = stroke(toast), text(toast, 14, "normal", "ink", { AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0) })
make("UIPadding", toastText, { PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18) })
bind(function() toast.BackgroundColor3, toast.BackgroundTransparency, toastLine.Transparency = L.bg, 0.08, 1 - (0.12 + L.edge * 0.2) end)
local toastTurn = 0
local function say(words)
	toastTurn += 1
	local me = toastTurn
	toastText.Text, toast.Visible = words, true
	task.delay(3.2, function() if me == toastTurn then toast.Visible = false end end)
end

---------------------------------------------------------------- slots
local colours = function() return { bg = "#" .. L.bg:ToHex(), w1 = "#" .. L.w1:ToHex(), w2 = "#" .. L.w2:ToHex(), acc = "#" .. L.acc:ToHex() } end
local function snap()
	local o = { v = {}, o = {} }
	for _, id in PAGE do
		for i, x in feats[id].o do if x.type ~= "upload" and x.type ~= "link" and x.type ~= "slots" then o.v[id .. "." .. i - 1] = val(id, i - 1) end end
		if not feats[id].fixed then o.o[id] = isOn(id) end
	end
	return o
end
local function same(a, b)
	for _, k in { "v", "o" } do for id, x in a[k] do if b[k][id] ~= x then return false end end end
	return true
end
local function clear()
	for _, id in PAGE do
		S.on[id] = nil
		for i in feats[id].o do S.val[id .. "." .. i - 1] = nil end
	end
end
local function load(l) clear() for k, x in l.v do S.val[k] = x end for k, x in l.o do S.on[k] = x end end
local redraw, bar
local function done() peek = nil save() apply() redraw() bar() end
local function busy() if S.edit then say("Save or cancel slot " .. S.edit.i .. " first.") return true end return false end
local sure = false
local act = {}
-- Picking a theme brings its colours, wallpaper and own values, and lets go of the last theme's own values
function act.wear(id)
	local look, drop, old, new = { v = { ["theme.0"] = id, ["wallpaper.0"] = "auto" }, o = { autocolor = false } }, {}, brings(), themes[id].set or {}
	local function one(k)
		local name, i = k:match("^(%a+)%.(%d)$")
		local mine, def
		if name then mine, def = S.val[k], feats[name].o[i + 1].def else mine, def = S.on[k], feats[k].on == true end
		if new[k] ~= nil or mine == old[k] then mine = nil drop[#drop + 1] = { name and S.val or S.on, k } end
		if mine == nil then mine = new[k] end
		if mine == nil then mine = def end
		look[name and "v" or "o"][k] = mine
	end
	for k in old do one(k) end
	for k in new do if old[k] == nil then one(k) end end
	return look, drop
end
function act.theme(id)
	local _, drop = act.wear(id)
	for _, d in drop do d[1][d[2]] = nil end
	put("theme", 0, id) put("wallpaper", 0, "auto") S.on.autocolor = false
	done()
end
function act.wall(id) put("wallpaper", 0, id) done() end
function act.start() if busy() then return end clear() done() end
function act.slot(i) local l = S.slots[i] if not l or busy() then return end load(l) done() say(l.name) end
function act.keep(i)
	if busy() then return end
	local s, w = snap(), wallId()
	s.name, s.c = (w:sub(1, 5) == "mine:" or w:sub(1, 3) == "id:") and "My photo" or theme().name, colours()
	S.slots[i] = s
	done()
	say("Saved in slot " .. i .. ".")
end
function act.edit(i) if busy() then return end local l = S.slots[i] S.edit = { i = i, name = l.name, before = snap() } sure = false load(l) done() end
function act.save()
	local e, s = S.edit, snap()
	local name = e.name:match("^%s*(.-)%s*$")
	s.name, s.c = name ~= "" and name or theme().name, colours()
	S.slots[e.i] = s
	S.edit = false
	done()
	say("Slot " .. e.i .. " saved.")
end
function act.cancel() local e = S.edit S.edit = false load(e.before) done() end
function act.empty() if not sure then sure = true return bar() end local e = S.edit S.slots[e.i] = false S.edit = false load(e.before) done() end
local function slotWall(l) local w = l.v["wallpaper.0"] if w == "auto" or not validWall(w) then return (themes[l.v["theme.0"]] or themes.obsidian).wall end return w end

do -- the bar for editing a slot
surface(editBar, 0.72, "edit")
local barItems = make("Frame", editBar, { Size = UDim2.fromScale(1, 1), ZIndex = 2 })
local barLabel = text(barItems, 16, "bold", "ink", { Position = px(13, 0), Size = dim(0, 70, 1, 0) })
local nameField, nameBox = field(barItems, 0.66, "Name", { Position = px(80, 8), Size = dim(1, -345, 0, 40) })
local barButtons = make("Frame", barItems, { AnchorPoint = Vector2.new(1, 0), Position = dim(1, -8, 0, 8), Size = px(0, 40), AutomaticSize = AUTO.X, ZIndex = 2 })
list(barButtons, 7, true)
chip(barButtons, "Save", { mode = "acc", h = 40, pad = 13, k = 0.72, weight = "semi", order = 1 }, function() act.save() end)
chip(barButtons, "Cancel", { h = 40, pad = 13, order = 2 }, function() act.cancel() end)
local _, emptyText = chip(barButtons, "Empty", { h = 40, pad = 13, order = 3 }, function() act.empty() end)
local function fitName() nameField.Size = px(math.max(60, (barItems.AbsoluteSize.X - barButtons.AbsoluteSize.X) / math.max(stageScale.Scale, 0.01) - 98), 40) end
on(barButtons:GetPropertyChangedSignal("AbsoluteSize"), fitName)
on(nameBox.FocusLost, function(enter) if enter and S.edit then act.save() end end)
on(nameBox:GetPropertyChangedSignal("Text"), function() if #nameBox.Text > 18 then nameBox.Text = nameBox.Text:sub(1, 18) end if S.edit then S.edit.name = nameBox.Text save() end end)
function bar()
	local e = S.edit
	editBar.Visible = e ~= false
	rows.Position, rows.Size = px(0, e and 121 or 56), dim(1, 0, 1, e and -121 or -56)
	if not e then return end
	barLabel.Text, emptyText.Text = "Slot " .. e.i, sure and "Really empty it?" or "Empty"
	if nameBox.Text ~= e.name then nameBox.Text = e.name end
	fitName()
end
end

---------------------------------------------------------------- photos: files in Zeko/photos, a link, or a Roblox image ID
local function scan()
	local ok, files = pcall(listfiles, ROOT .. "photos")
	if not ok then return end
	local found, order, new = {}, {}, nil
	for _, path in files do
		local name = path:match("([^/\\]+)$")
		if name and (name:lower():match("%.png$") or name:lower():match("%.jpe?g$")) and #order < 12 then
			local id = "mine:" .. name
			found[id] = ROOT .. "photos/" .. name
			order[#order + 1] = id
			if not photoSet[id] then new = id end
		end
	end
	local changed = new ~= nil or #order ~= #photos
	table.sort(order)
	photos, photoSet = order, found
	return changed, new
end
scan()
local note = ""
local noteLabel
local function tell(words) note = words if noteLabel and noteLabel.Parent then noteLabel.Text = words noteLabel.Visible = words ~= "" end end
local function isPicture(b) return b:sub(1, 8) == "\137PNG\r\n\26\n" and "png" or b:sub(1, 3) == "\255\216\255" and "jpg" or nil end
local function link(words)
	words = words:match("^%s*(.-)%s*$")
	local id = words:match("^(%d+)$") or words:match("^rbxassetid://(%d+)$")
	if id and #id >= 5 then
		tell("Trying the image…")
		-- Roblox loads only pictures that are on the screen, so this one is there, almost invisible
		local test = make("ImageLabel", gui, { Size = px(2, 2), Position = dim(0.5, 0, 0.5, 0), ImageTransparency = 0.98, ZIndex = 20, Image = "rbxassetid://" .. id })
		local from = os.clock()
		repeat task.wait(0.1) until test.IsLoaded or os.clock() - from > 6
		local ok = test.IsLoaded
		test:Destroy()
		if not ok then return tell("Roblox can't show that ID. Use the ID of an image, not of a decal or shirt.") end
		act.wall("id:" .. id)
		return tell("Done. The picture is your wallpaper now.")
	end
	if not words:match("^https://[^%s]+%.[^%s]+") then return tell("That is not a full address. It should start with https://, or be a Roblox image ID.") end
	tell("Getting the picture…")
	local ok, r = pcall(request, { Url = words, Method = "GET" })
	if not ok or type(r) ~= "table" or r.StatusCode ~= 200 or type(r.Body) ~= "string" then return tell("That address didn't answer with a picture.") end
	local kind = isPicture(r.Body)
	if not kind then return tell("That is not a PNG or JPG picture. Right-click the picture and choose Copy image address.") end
	local name = "link-" .. os.time() .. "." .. kind
	if not pcall(writefile, ROOT .. "photos/" .. name, r.Body) then return tell("The picture could not be saved.") end
	scan()
	act.wall("mine:" .. name)
	tell("Done. The picture is your wallpaper now.")
end
function act.remove(id)
	local file = photoSet[id]
	if not file then return end
	-- The file is moved, not lost: it may be the only copy
	local ok = pcall(function() makefolder("Zeko/removed") writefile("Zeko/removed/" .. file:match("([^/]+)$"), readfile(file)) delfile(file) end)
	if not ok or has(file) then return say("Not removed. Try again.") end
	scan()
	if S.val["wallpaper.0"] == id then put("wallpaper", 0, "auto") S.on.autocolor = false end
	local used = {}
	for i, l in S.slots do if l and l.v["wallpaper.0"] == id then l.v["wallpaper.0"], l.o.autocolor, l.c = "auto", false, slotOwn(l) used[#used + 1] = i end end
	if #used > 0 then say("Slot " .. table.concat(used, ", ") .. " used that photo. It uses its theme now.") end
	done()
end

---------------------------------------------------------------- the rows
local order = 0
local function nextOrder() order += 1 return order end
local soon = 0
local function show(p) soon += 1 local me = soon task.delay(p and 0.11 or 0.06, function() if alive and me == soon and p ~= peek then peek = p apply() end end) end
local function innerWidth() return winW - column - 20 - 24 end

-- Tiles in lines of five. Lines are as high as their highest tile
local function gallery(parent, items, cols)
	local box = make("Frame", parent, { LayoutOrder = nextOrder() })
	local cells = {}
	for i, it in items do cells[i] = it(box) end
	bind(function()
		local n = cols or math.max(1, math.floor((innerWidth() + 9) / 127))
		local w, y, high = (innerWidth() - 9 * (n - 1)) / n, 0, 0
		for i, c in cells do
			local k = (i - 1) % n
			if k == 0 and i > 1 then y += high + 9 high = 0 end
			local h = 84 + math.round(20 * L.ts)
			c.tile.Size = px(w, h)
			c.frame.Position, c.frame.Size = px(k * (w + 9), y), px(w, h + (c.extra and 44 or 0))
			if c.extra then c.extra.Position, c.extra.Size = px(0, h), px(w, 44) end
			high = math.max(high, h + (c.extra and 44 or 0))
		end
		box.Size = dim(1, 0, 0, y + high)
	end)
end
local function tile(o)
	return function(parent)
		local f = make("Frame", parent)
		local b = make("TextButton", f)
		corner(b, 0.72)
		local over, line = false, stroke(b, 2)
		bind(function()
			local p = o.pressed and o.pressed() or false
			line.Color, line.Transparency = L.acc, p and 0 or 1
			b.BackgroundColor3, b.BackgroundTransparency = p and L.acc or WHITE, p and L.glass and 0.86 or over and 0.92 or 1
		end)
		shadow(b, false, 3, 14, function() return o.pressed and o.pressed() and L.glow * 0.94 or 0 end, function() return L.acc end)
		local pic = make("ImageLabel", b, { Position = px(6, 6), Size = dim(1, -12, 0, 70), BackgroundTransparency = o.plus and 1 or 0, BackgroundColor3 = o.back or BLACK, Image = o.image or "", ScaleType = Enum.ScaleType.Crop, ZIndex = 2 })
		if not o.back and not o.plus then pic.BackgroundTransparency = 0.7 end
		corner(pic, 0.5)
		if o.c then
			local tone = make("Frame", pic, { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromHex(o.c.bg), BackgroundTransparency = o.image ~= "" and 0.6 or 1 })
			corner(tone, 0.5)
			for i, y in { 10, 24, 38 } do corner(make("Frame", pic, { Position = px(7, y), Size = dim(0.26, 0, 0, 8), BackgroundTransparency = i == 1 and 0 or 0.78, BackgroundColor3 = i == 1 and Color3.fromHex(o.c.acc) or WHITE, ZIndex = 2 }), 0.22) end
			for _, y in { 10, 37 } do
				local card = make("Frame", pic, { Position = dim(0.39, 0, 0, y), Size = dim(0.54, 0, 0, 22), BackgroundTransparency = 0.2, BackgroundColor3 = Color3.fromHex(o.c.bg), ZIndex = 2 })
				corner(card, 0.33)
				if o.c.line then local thin = stroke(card) bind(function() thin.Transparency = 0.76 - L.edge * 0.12 end) end
			end
		end
		local edge = stroke(pic, o.plus and 1.5 or 1)
		if o.plus then
			edge.Transparency = 0.55
			make("UIGradient", edge, { Rotation = 45, Scale = 0.045, TileMode = Enum.GradientTileMode.Repeat, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0), NumberSequenceKeypoint.new(0.56, 1), NumberSequenceKeypoint.new(1, 1) }) })
			text(pic, 26, "normal", "dim", { Text = "+", Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center })
		else
			bind(function() edge.Transparency = 1 - math.min(1, 0.17 + L.edge * 0.12) end)
			shadow(pic, true, 1.5, 1, function() return L.edge * 0.34 end)
			local gloss = make("Frame", pic, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = WHITE, ZIndex = 3 })
			corner(gloss, 0.5)
			local g = make("UIGradient", gloss, { Rotation = 90 })
			bind(function() gloss.Visible = L.glass g.Transparency = alphas(0, L.shine * 0.28, 0.55, 0, 1, 0) end)
		end
		text(b, 13, "medium", "ink", { Text = o.name, Position = px(10, 78), Size = dim(1, -16, 1, -80), TextTruncate = Enum.TextTruncate.AtEnd })
		press(b, o.click)
		local function hover(x) over = x if not (o.pressed and o.pressed()) then b.BackgroundColor3 = WHITE b.BackgroundTransparency = x and 0.92 or 1 end end
		b.MouseEnter:Connect(function() hover(true) if o.peek and not (o.pressed and o.pressed()) then show(o.peek()) else show(nil) end end)
		b.MouseLeave:Connect(function() hover(false) show(nil) end)
		local extra
		if o.extra then
			extra = make("TextButton", f)
			text(extra, 13, "normal", "dim", { Text = o.extra[1], Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center })
			press(extra, o.extra[2])
		end
		return { frame = f, tile = b, extra = extra }
	end
end
local special = {}
function special.themes(parent)
	local groups, names = {}, {}
	for _, t in D.themes do if not groups[t.group] then groups[t.group] = {} names[#names + 1] = t.group end table.insert(groups[t.group], t) end
	for _, g in names do
		text(parent, 13, "normal", "dim", { Text = g, Size = dim(1, 0, 0, 22), LayoutOrder = nextOrder() })
		local items = {}
		for i, t in groups[g] do
			items[i] = tile({ name = t.name, c = t, image = picture(t.wall, true), back = Color3.fromHex(t.w2), pressed = function() return val("theme", 0) == t.id end, click = function() act.theme(t.id) end,
				peek = function() return (act.wear(t.id)) end })
		end
		gallery(parent, items)
	end
end
function special.walls(parent)
	local items = {}
	local function add(id, name, image, extra)
		items[#items + 1] = tile({ name = name, image = image, extra = extra, pressed = function() return val("wallpaper", 0) == id end, click = function() act.wall(id) end, peek = function() return { v = { ["wallpaper.0"] = id }, o = {} } end })
	end
	add("auto", "From theme", picture(themes[val("theme", 0)].wall, true))
	add("none", "No picture", "")
	local now = val("wallpaper", 0)
	if now:sub(1, 3) == "id:" then add(now, "Roblox image", picture(now)) end
	for i, id in photos do add(id, "My photo " .. i, picture(id), { "Remove", function() act.remove(id) end }) end
	for _, w in D.walls do add(w.id, w.name, picture(w.id, true)) end
	gallery(parent, items)
end
function special.slots(parent)
	local items = {}
	for i = 1, 5 do
		local l = S.slots[i]
		if l then
			items[i] = tile({ name = i .. ". " .. l.name, c = { bg = l.c.bg, acc = l.c.acc, line = (themes[l.v["theme.0"]] or {}).line }, image = picture(slotWall(l), true), back = Color3.fromHex(l.c.w2), extra = { "Edit", function() act.edit(i) end }, click = function() act.slot(i) end,
				pressed = function() if S.edit then return S.edit.i == i end return same(snap(), l) end, peek = function() return not S.edit and l or nil end })
		else
			items[i] = tile({ name = "Save here", plus = true, click = function() act.keep(i) end })
		end
	end
	gallery(parent, items, 5)
end
function special.upload(parent)
	text(parent, 14, "normal", "ink", { Text = "Drop a picture in the folder Opiumware > workspace > Zeko > photos. It shows up by itself.", TextWrapped = true, Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
end
function special.link(parent)
	local line = make("Frame", parent, { Size = dim(1, 0, 0, 44), LayoutOrder = nextOrder() })
	local _, box = field(line, 0.66, "Link or Roblox image ID", { Size = dim(1, -72, 1, 0) })
	local go = function() if box.Text ~= "" then task.spawn(link, box.Text) end end
	local b = chip(line, "Use", { mode = "acc", h = 44, pad = 18, k = 0.72, weight = "semi" }, go)
	b.AnchorPoint, b.Position = Vector2.new(1, 0), UDim2.fromScale(1, 0)
	box.FocusLost:Connect(function(enter) if enter then go() end end)
	noteLabel = text(parent, 13, "normal", "dim", { Text = note, Visible = note ~= "", TextWrapped = true, Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
end

local slide, playOpen
local function number(x) local s = string.format("%.2f", x):gsub("0+$", ""):gsub("%.$", "") return s end
local function changed(id, i) if not isOn(id) and not feats[id].fixed and not act.tap[id] and not act.clash(id) then S.on[id] = true act.turned(id) end save() apply() if id == "anim" and i < 2 then playOpen() end end
local function control(parent, f, i, o)
	local line = make("Frame", parent, { Size = dim(1, 0, 0, 36), LayoutOrder = nextOrder() })
	text(line, 14, "normal", "dim", { Text = o.name, Size = dim(0, 150, 1, 0) })
	if o.type == "slider" then
		local hit = make("TextButton", line, { Position = px(160, 0), Size = dim(1, -222, 1, 0), ZIndex = 2 })
		local track = make("Frame", hit, { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = dim(1, 0, 0, 10), BackgroundColor3 = WHITE })
		corner(track, FULL)
		local done_ = make("Frame", track, { BackgroundTransparency = 0 })
		corner(done_, FULL)
		local gloss = make("Frame", track, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = WHITE, ZIndex = 2 })
		corner(gloss, FULL)
		local g, edge = make("UIGradient", gloss, { Rotation = 90 }), stroke(gloss)
		local knob = make("Frame", hit, { AnchorPoint = Vector2.new(0.5, 0.5), Size = px(24, 24), BackgroundTransparency = 0, BackgroundColor3 = WHITE, ZIndex = 3 })
		corner(knob, FULL)
		make("UIShadow", knob, { Offset = px(0, 2), BlurRadius = UDim.new(0, 7), Color = BLACK, Transparency = 0.47 })
		local out = text(line, 14, "normal", "ink", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = dim(0, 58, 1, 0), TextXAlignment = Enum.TextXAlignment.Right })
		bind(function()
			local now = val(f.id, i)
			local p = (now - o.min) / (o.max - o.min)
			track.BackgroundTransparency = L.glass and 0.88 or 0.82
			done_.BackgroundColor3, done_.BackgroundTransparency, done_.Size = L.acc, L.glass and 0.38 or 0, UDim2.new(p, 12 - 24 * p, 1, 0)
			gloss.Visible = L.glass
			g.Transparency, edge.Transparency = alphas(0, L.shine * 0.7, 0.6, 0, 1, 0), 1 - L.edge * 0.2
			knob.Position = UDim2.new(p, 12 - 24 * p, 0.5, 0)
			out.Text = number(now) .. o.unit
		end)
		hit.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
			L.hold = f.id == "size" and i == 0 -- the menu size changes when you let go, or the slider would run away from the mouse
			slide = function(x)
				local k = stageScale.Scale
				local p = math.clamp((x - hit.AbsolutePosition.X - 12 * k) / (hit.AbsoluteSize.X - 24 * k), 0, 1)
				local n = math.clamp(math.round((o.min + p * (o.max - o.min)) / o.step) * o.step, o.min, o.max)
				if math.abs(n - val(f.id, i)) > 1e-6 then put(f.id, i, n) changed(f.id, 9) end
			end
			slide(input.Position.X)
		end)
	elseif o.type == "key" then
		line.Size = dim(1, 0, 0, 38)
		local b, word = chip(line, "", { mode = function() return L.listen == f.id and "acc" or "soft" end, pad = 16 }, function() act.listen(f.id) end)
		b.Position = px(160, 0)
		bind(function() word.Text = act.keyName(f.id) end)
	else
		line.Size, line.AutomaticSize = dim(1, 0, 0, 38), AUTO.Y
		local seg = make("Frame", line, { Position = px(160, 0), Size = dim(1, -160, 0, 38), AutomaticSize = AUTO.Y, ZIndex = 2 })
		list(seg, 5, true, { Wraps = true })
		for n, x in o.list do
			chip(seg, x, { mode = function() return val(f.id, i) == x and "acc" or "soft" end, order = n }, function() put(f.id, i, x) changed(f.id, i) end)
		end
	end
end
local function switch(parent, id)
	local b = make("TextButton", parent, { AnchorPoint = Vector2.new(1, 0.5), Position = dim(1, -9, 0.5, 0), Size = px(52, 44), ZIndex = 3 })
	local t = make("Frame", b, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = px(46, 27) })
	surface(t, FULL, function() return isOn(id) and "acc" or "soft" end)
	bind(function() if not isOn(id) then t.BackgroundTransparency = 0.79 end end)
	local knob = make("Frame", t, { AnchorPoint = Vector2.new(0.5, 0.5), Position = dim(0, isOn(id) and 32.5 or 13.5, 0.5, 0), Size = px(20, 20), BackgroundTransparency = 0, BackgroundColor3 = WHITE, ZIndex = 3 })
	corner(knob, FULL)
	press(b, function()
		local no = not isOn(id) and act.clash(id)
		if no then S.open = id save() redraw() return say(no) end -- its key is right there to change
		S.on[id] = not isOn(id)
		act.turned(id)
		save()
		apply()
		local from, to = knob.Position.X.Offset, isOn(id) and 32.5 or 13.5
		move(knob, 0.18, SOFT, function(k) if knob.Parent then knob.Position = dim(0, from + (to - from) * k, 0.5, 0) end end)
	end)
end

local query, tabButtons = "", {}
local function row(f)
	local open = S.open == f.id
	local r = make("Frame", rows, { Size = dim(1, -2, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	local _, shine = surface(r, 0.72, "row")
	shine.Size = dim(1, 0, 0, 50)
	local top = make("TextButton", r, { Size = dim(1, 0, 0, 52), ZIndex = 2 })
	local names = make("Frame", top, { Position = px(12, 0), Size = dim(1, -80, 1, 0) })
	list(names, 7, true)
	text(names, 15, "semi", "ink", { Text = f.name, AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0), LayoutOrder = 1 })
	if f.tag then tagOn(names, f.tag, 2) end
	if act.star then
		local star, over = act.star(names, f)
		if star then star.LayoutOrder = 3 r.MouseEnter:Connect(function() over(true) end) r.MouseLeave:Connect(function() over(false) end) end
	end
	if f.id == "alloff" then
		local b = chip(top, "Turn off", {}, act.allOff)
		b.AnchorPoint, b.Position, b.ZIndex = Vector2.new(1, 0.5), dim(1, -9, 0.5, 0), 3
	end
	if f.key then
		local k = make("Frame", top, { AnchorPoint = Vector2.new(1, 0.5), Position = dim(1, -12, 0.5, 0), Size = px(24, 24) })
		surface(k, 0.39, "soft")
		text(k, 13, "normal", "dim", { Text = f.key, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center })
	end
	for _, o in f.o do if o.type == "key" then
		local k = make("Frame", top, { AnchorPoint = Vector2.new(1, 0.5), Position = dim(1, f.id == "alloff" and -26 - 70 * L.ts or -72, 0.5, 0), Size = px(0, 24), AutomaticSize = AUTO.X })
		local mode = function() return act.active(f.id) and "acc" or "soft" end -- lights up while the function runs
		surface(k, 0.39, mode)
		local word = text(k, 13, "normal", function() return mode() == "acc" and onTint(mode)() or L.dim end, { AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0) })
		make("UIPadding", word, { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) })
		bind(function() word.Text = act.keyName(f.id) end)
	end end
	if not f.fixed then switch(top, f.id) end
	press(top, function() S.open = not open and f.id or false peek = nil save() redraw() end)
	if not open then return end
	local opts = make("Frame", r, { Position = px(12, 54), Size = dim(1, -24, 0, 0), AutomaticSize = AUTO.Y, ZIndex = 2 })
	list(opts, 9)
	make("UIPadding", opts, { PaddingBottom = UDim.new(0, 12) })
	text(opts, 13, "normal", "dim", { Text = f.does, TextWrapped = true, Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	for i, o in f.o do local s = special[o.source == "themes" and "themes" or o.source == "walls" and "walls" or o.type] if s then s(opts) else control(opts, f, i - 1, o) end end
end
function redraw()
	local y = rows.CanvasPosition
	for _, c in rows:GetChildren() do if c:IsA("GuiObject") then c:Destroy() end end
	table.clear(rowBinds)
	into, order = rowBinds, 0
	local page
	for _, p in D.pages do if p.id == S.page then page = p end end
	if not page then -- saved on a page that is gone now
		for _, p in D.pages do if p.id == "appearance" then page = p end end
		S.page = page.id
		for _, f in binds do f() end
	end
	title.Text = query ~= "" and "Search" or page.name
	local n, q, part = 0, query:lower(), nil
	do
		for _, f in D.features do if q == "" and f.page == S.page or q ~= "" and (f.name .. " " .. f.does):lower():find(q, 1, true) then
			n += 1
			if q == "" and f.section and f.section ~= part then -- a small title above each part of a long page
				part = f.section
				local head = make("Frame", rows, { Size = dim(1, -2, 0, 24), LayoutOrder = nextOrder() })
				text(head, 13, "medium", "dim", { Text = part, Position = px(3, 2), Size = UDim2.fromScale(1, 1) })
			end
			if f.id == "favourites" then if q == "" then act.pinned() else n -= 1 end elseif f.group and act.tiles then act.tiles(f) else row(f) end end end
		if act.tiles then act.tiles() end
	end
	if n == 0 then text(rows, 16, "normal", "dim", { Text = q ~= "" and "Nothing found." or "Comes later.", Size = dim(1, 0, 0, 76), TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = nextOrder() })
	elseif q == "" and S.page == "appearance" then
		local b = make("TextButton", rows, { Size = px(110, 44), LayoutOrder = nextOrder() })
		text(b, 14, "normal", "dim", { Text = "Start look", Position = px(12, 0), Size = UDim2.fromScale(1, 1) })
		press(b, function() act.start() end)
	end
	into = binds
	rows.CanvasPosition = y
	for _, f in tabButtons do f() end
end

---------------------------------------------------------------- sidebar
local shut
do
	-- The top of the left side: the logo and the name, also a good place to drag the window
	local mark = icon(side, D.logo, 22)
	local name = text(side, 17, "semi", "ink", { Text = "Zeko", Position = px(44, 8), Size = dim(1, -50, 0, 38), ZIndex = 2 })
	bind(function()
		mark.ImageColor3, name.Visible = L.ink, not L.icons
		mark.Position = L.icons and dim(0.5, -11, 0, 16) or px(15, 16)
	end)
	-- Buttons of the window. All the same size and colour as the theme, and none of them ends Zeko
	local function button(name_, click)
		local b = make("TextButton", body, { Size = px(36, 36), ZIndex = 3 })
		surface(b, 0.5, "soft")
		local pic, over = icon(b, D.icon[name_], 18, { Position = dim(0.5, -9, 0.5, -9) }), false
		local function draw() pic.ImageColor3 = over and L.ink or L.dim end
		bind(draw)
		b.MouseEnter:Connect(function() over = true draw() end)
		b.MouseLeave:Connect(function() over = false draw() end)
		press(b, click)
		return b, pic
	end
	local b = button("panel", function()
		if L.hide then put("size", 3, S.at.side or "Full") else S.at.side = val("size", 3) put("size", 3, "Hidden") end
		done()
	end)
	b.Position, title.Position, title.Size = px(2, 4), px(48, 0), dim(1, -390, 0, 44)
	local small = button("minus", function() shut(true) end)
	small.AnchorPoint, small.Position = Vector2.new(1, 0), dim(1, -44, 0, 4)
	local size, pic
	size, pic = button("grow", function()
		big = not big
		apply()
		redraw()
		move("size", 0.22, SOFT, function(k) grow = 0.95 + 0.05 * k place() end)
	end)
	size.AnchorPoint, size.Position = Vector2.new(1, 0), dim(1, -4, 0, 4)
	bind(function()
		local n = D.icon[big and "shrink" or "grow"] - 1
		pic.ImageRectOffset = Vector2.new(D.cell * (n % D.across), D.cell * (n // D.across))
	end)
	L.sideButton, L.smallButton, L.sizeButton = b, small, size
end
local tabs = make("ScrollingFrame", side, { Position = px(0, 52), Size = dim(1, 0, 1, -60), ScrollBarThickness = 0, CanvasSize = px(0, 0), AutomaticCanvasSize = AUTO.Y, ZIndex = 2 })
make("UIPadding", tabs, { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) })
list(tabs, 2)
for i, p in D.pages do
	local over = false
	local here = function() return S.page == p.id and query == "" end
	local mode = function() return here() and "acc" or "none" end
	local b = make("TextButton", tabs, { Size = dim(1, 0, 0, 42), LayoutOrder = i })
	surface(b, 0.55, mode)
	local colour = function() return here() and (L.glass and WHITE or L.onacc) or L.dim end
	local pic = icon(b, p.pic, 19)
	local name = text(b, 14, "medium", colour, { Text = p.name, Position = px(39, 0), Size = dim(1, -60, 1, 0) })
	local count = p.fresh > 0 and text(b, 13, "semi", function() return here() and colour() or L.acc end, { Text = tostring(p.fresh), TextXAlignment = Enum.TextXAlignment.Right }) or nil
	local function draw()
		pic.ImageColor3 = colour()
		pic.Position = L.icons and dim(0.5, -9.5, 0.5, -9.5) or dim(0, 10, 0.5, -9.5)
		name.Visible = not L.icons
		name.TextColor3 = colour()
		if count then count.Position, count.Size = L.icons and dim(1, -24, 0, 1) or dim(1, -30, 0, 0), L.icons and px(20, 18) or dim(0, 20, 1, 0) end
		if not here() then -- the more the window goes, the more each name stands on its own dark plate, like the rows
			local plate = 0.76 * math.max(0, 1 - L.op * 2)
			b.BackgroundColor3, b.BackgroundTransparency = mix(L.bg, over and plate > 0 and WHITE or BLACK, over and plate > 0 and 0.12 or 0.72), 1 - plate
			if over and plate == 0 then b.BackgroundColor3, b.BackgroundTransparency = WHITE, 0.93 end
		end
	end
	bind(draw)
	tabButtons[i] = function() for _, f in binds do f() end end
	b.MouseEnter:Connect(function() over = true draw() end)
	b.MouseLeave:Connect(function() over = false draw() end)
	press(b, function() S.page, query, search.Text = p.id, "", "" if p.id == "farm" then S.open = p.id elseif p.id == "drivingempire" then S.open = "delivery" end rows.CanvasPosition = Vector2.zero save() redraw() end)
end
tabButtons = { function() for _, f in binds do f() end end }
on(search:GetPropertyChangedSignal("Text"), function() local q = search.Text:match("^%s*(.-)%s*$") if q ~= query then query = q redraw() end end)

---------------------------------------------------------------- pill, opening and closing
-- The pill is a small piece of the window: same wallpaper, same glass. Drag it anywhere
-- (kept in its own block: Luau allows 200 locals in one place)
local pill, pillText, placePill, pillEdge, dragPill, pillGrab, pillMoved
local pillPop, pillOver = 1, false
do
pill = make("TextButton", gui, { AnchorPoint = Vector2.new(0.5, 0.5), Size = px(0, 36), AutomaticSize = AUTO.X, Visible = false, ZIndex = 5 })
corner(pill, FULL)
local pillBack = make("Frame", pill, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = WHITE, ZIndex = 0 })
corner(pillBack, FULL)
local pillGrad = make("UIGradient", pillBack, { Rotation = 60 })
local pillWall = make("ImageLabel", pill, { Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop })
corner(pillWall, FULL)
local pillDark = make("Frame", pill, { Size = UDim2.fromScale(1, 1), ZIndex = 2 })
corner(pillDark, FULL)
local pillShine = make("Frame", pill, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = WHITE, ZIndex = 3 })
corner(pillShine, FULL)
local pillGloss, pillLine = make("UIGradient", pillShine, { Rotation = 90 }), stroke(pill)
shadow(pillBack, false, 6, 18, function() return L.sh * 0.8 end, function() return BLACK end)
shadow(pillShine, true, 1.5, 1, function() return L.edge * 0.34 end)
local pillIn = make("Frame", pill, { Size = dim(0, 0, 1, 0), AutomaticSize = AUTO.X, ZIndex = 4 })
make("UIPadding", pillIn, { PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 14) })
list(pillIn, 8, true)
local badge = make("Frame", pillIn, { Size = px(26, 26), LayoutOrder = 1 })
surface(badge, FULL, "acc")
local pillLogo = icon(badge, D.logo, 15, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ZIndex = 3 })
pillText = text(pillIn, 14, "semi", "ink", { AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0), LayoutOrder = 2 })
local pillScale = make("UIScale", pill)
local function pillSpot() return S.pill and S.pill[1] * view.X or view.X / 2, S.pill and S.pill[2] * view.Y or 10 + 18 * L.ui end
function placePill()
	pillScale.Scale = L.ui * pillPop
	local x, y = pillSpot()
	local w, h = pill.AbsoluteSize.X / 2 + 6, 18 * L.ui + 6 -- never off the screen
	pill.Position = px(math.clamp(x, w, math.max(w, view.X - w)), math.clamp(y, h, view.Y - h))
end
function pillEdge()
	pillLine.Color = pillOver and L.acc or WHITE
	pillLine.Transparency = pillOver and 0.25 or 1 - (0.12 + L.edge * 0.3)
end
bind(function()
	pillGrad.Color = ColorSequence.new(L.w1, L.w2)
	pillWall.Image, pillWall.ImageTransparency = picture(L.wall, true), 1 - L.wallA
	pillDark.BackgroundColor3, pillDark.BackgroundTransparency = mix(L.bg, BLACK, 0.7), 1 - math.max(L.dark, 0.35)
	pillShine.Visible = L.glass
	pillGloss.Transparency = alphas(0, L.shine * 0.28, 0.55, 0, 1, 0)
	pillLogo.ImageColor3 = L.glass and WHITE or L.onacc
	pillEdge()
	placePill()
end)
on(pill:GetPropertyChangedSignal("AbsoluteSize"), placePill)
local function hoverPill(x)
	pillOver = x
	pillEdge()
	local from, to = pillPop, x and 1.06 or 1
	move("pill", 0.18, SOFT, function(k) pillPop = from + (to - from) * k placePill() end)
end
pill.MouseEnter:Connect(function() hoverPill(true) end)
pill.MouseLeave:Connect(function() hoverPill(false) end)
pill.InputBegan:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
	pillMoved = false
	Run.RenderStepped:Wait() -- the position is one frame late
	if not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then return end
	local m = UIS:GetMouseLocation()
	pillGrab = { m.X, m.Y, pill.Position.X.Offset, pill.Position.Y.Offset }
end)
function dragPill(m)
	local x, y = m.X - pillGrab[1], m.Y - pillGrab[2]
	if not pillMoved and x * x + y * y < 25 then return end -- a shaky click is still a click
	pillMoved = true
	S.pill = { (pillGrab[3] + x) / view.X, (pillGrab[4] + y) / view.Y }
	placePill()
	S.pill = { pill.Position.X.Offset / view.X, pill.Position.Y.Offset / view.Y }
end
end
local fps, frames, since = 60, 0, os.clock()
local function pillWords()
	local k = val("anim", 2)
	local t = k == "Clock" and os.date("%H:%M") or k == "FPS" and fps .. " FPS" or "Zeko"
	if pillText.Text ~= t then pillText.Text = t end
end
local function play(open, finished)
	local kind, time = isOn("anim") and val("anim", 0) or "None", val("anim", 1)
	local function rest() stage.Parent = gui veil.Visible = false grow, lift, shift = 1, 0, 0 place() if finished then finished() end end
	if kind == "None" then moves.stage = nil return rest() end
	veil.Visible = true
	stage.Parent = veil
	if kind == "Grow from pill" and val("anim", 2) == "Hidden" then kind = "Zoom" end
	local hx, hy = home()
	local dx, dy = pill.Position.X.Offset - hx * view.X, pill.Position.Y.Offset - hy * view.Y
	move("stage", time, open and OPEN or CLOSE, function(k)
		local a = open and k or 1 - k
		grow, lift, shift = 1, 0, 0
		if kind == "Grow from pill" then grow, lift, shift = 0.12 + 0.88 * a, dy * (1 - a), dx * (1 - a) elseif kind == "Zoom" then grow = 0.82 + 0.18 * a elseif kind == "Slide" then lift = 90 * (1 - a) end
		veil.GroupTransparency = 1 - math.clamp(a, 0, 1)
		place()
	end, rest)
end
function playOpen() play(true) end
local closeWheel
function shut(x, atOnce)
	if x == isShut then return end
	isShut = x
	frosted()
	pillWords()
	local hidden = val("anim", 2) == "Hidden"
	pill.Visible = x and not hidden
	if x and hidden then say("Right Shift opens Zeko.") end
	peek, L.listen = nil, nil
	soon += 1
	if x then
		if search:IsFocused() then search:ReleaseFocus() end
		frames, since = 0, os.clock()
		pillOver = false
		pillEdge()
		move("pill", 0.35, SOFT, function(k) pillPop = 1.35 - 0.35 * k placePill() end)
		if atOnce then stage.Visible = false else play(false, function() stage.Visible = false end) end
	else
		stage.Visible = true
		apply()
		play(true)
	end
end
press(pill, function() if not pillMoved then shut(false) end end)

---------------------------------------------------------------- slot wheel: hold ] and point, or press 1 to 5
local wheel = make("Frame", gui, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = px(400, 400), Visible = false, Active = true, ZIndex = 6 })
make("TextButton", wheel, { Modal = true, Size = px(0, 0) })
corner(wheel, FULL)
local wheelName
do
local wheelBack = make("Frame", wheel, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, ZIndex = 0 })
corner(wheelBack, FULL)
local wheelGrad = make("UIGradient", wheelBack, { Type = Enum.GradientType.Radial })
local wheelLine, wheelScale = stroke(wheel), make("UIScale", wheel)
shadow(wheelBack, false, 20, 70, function() return math.min(1, L.sh * 1.1) end, function() return BLACK end)
shadow(wheelBack, true, 1.5, 1, function() return L.edge * 0.34 end)
wheelName = text(wheel, 15, "bold", "ink", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = px(150, 60), TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Center })
bind(function() wheelBack.BackgroundColor3 = L.bg wheelGrad.Transparency = L.line and alphas(0, 1, 1, 1) or alphas(0, 0.92, 0.3, 0.92, 1, 0.78) wheelLine.Transparency = 1 - (L.line and 0.2 or 0.1 + L.edge * 0.3) wheelScale.Scale = math.min(1, view.X * 0.92 / 400, view.Y * 0.92 / 400) end)
end
local picks = {}
for i = 1, 5 do
	local a = math.rad(i * 72 - 162)
	local b = make("TextButton", wheel, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5 + math.cos(a) * 0.36, 0.5 + math.sin(a) * 0.36), Size = px(100, 100), ZIndex = 2 })
	corner(b, FULL)
	local image = make("ImageLabel", b, { Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Crop, BackgroundTransparency = 0 })
	corner(image, FULL)
	local tone = make("Frame", image, { Size = UDim2.fromScale(1, 1) })
	corner(tone, FULL)
	local shine = make("Frame", b, { Size = UDim2.fromScale(1, 1), ZIndex = 2 })
	corner(shine, FULL)
	shadow(shine, true, 2, 3, function() return S.slots[i] and L.edge * 0.6 or 0 end)
	shadow(shine, true, -8, 16, function() return S.slots[i] and L.shine * 0.2 or 0 end)
	picks[i] = { b = b, image = image, tone = tone, line = stroke(shine, 2), scale = make("UIScale", b), word = text(b, 20, "bold", "ink", { Text = tostring(i), Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 4 }) }
end
local spin
local function point(i)
	if not spin or spin.i == i then return end
	spin.i = i
	peek = i and S.slots[i] or nil
	apply()
	for k, p in picks do
		local l = S.slots[k]
		p.line.Color, p.line.Transparency = k == i and Color3.fromHex(l.c.acc) or WHITE, k == i and 0 or l and 0.7 or 0.88
		local from, to = p.scale.Scale, k == i and 1.18 or 1
		if from ~= to then move(p.b, 0.15, SOFT, function(t) p.scale.Scale = from + (to - from) * t end) end
	end
	wheelName.Text = i and S.slots[i].name or "Pick a slot"
end
local function openWheel(held)
	if spin or busy() then return end
	local any = false
	for k, p in picks do
		local l = S.slots[k]
		any = any or l ~= false
		p.image.Image = l and picture(slotWall(l), true) or ""
		p.image.BackgroundTransparency, p.image.BackgroundColor3 = l and 0 or 1, l and Color3.fromHex(l.c.w2) or BLACK
		p.tone.BackgroundTransparency, p.tone.BackgroundColor3 = l and 0.6 or 1, l and Color3.fromHex(l.c.bg) or BLACK
		p.word.TextTransparency = l and 0 or 0.6
		p.scale.Scale = 1
	end
	if not any then return say("Your slots are empty. Save a look first.") end
	spin = { i = 0, held = held }
	point(nil)
	wheel.Visible = true
end
function closeWheel(take)
	if not spin then return end
	local i = spin.i
	spin = nil
	wheel.Visible = false
	peek = nil
	if take and i and i > 0 then act.slot(i) else apply() end
end
for i, p in picks do press(p.b, function() if S.slots[i] then point(i) closeWheel(true) end end) end

---------------------------------------------------------------- camera page: everything here is only your own camera
;(function() -- its own function: one place holds at most 200 locals
local Players, CAS = game:GetService("Players"), game:GetService("ContextActionService")
local player, NAME = Players.LocalPlayer, Http:GenerateGUID(false)
local function down(k) return UIS:IsKeyDown(Enum.KeyCode[k]) end
local function ease(dt, speed) return 1 - math.exp(-dt * speed) end
local function root() local c = player.Character return c and c:FindFirstChild("HumanoidRootPart") end

-- Holds one property. The game's own value is remembered (also when the game changes it meanwhile) and put back after
local held = {}
local function near(a, b) if type(a) == "number" and type(b) == "number" then return math.abs(a - b) < 0.01 end return a == b end
local function hold(o, prop, want)
	local h = held[prop]
	if h and h.o ~= o then h = nil end
	if want == nil then
		held[prop] = nil
		if h and near(o[prop], h.set) then o[prop] = h.base end
		return
	end
	local now = o[prop]
	if not h then h = { o = o, base = now } held[prop] = h elseif not near(now, h.set) then h.base = now end
	if not near(now, want) then o[prop] = want end
	h.set = o[prop]
end
local function base(o, prop) local h = held[prop] return h and h.o == o and near(o[prop], h.set) and h.base or o[prop] end

-- Keys: the switch gets a function ready, its key starts and stops it. RUN holds what to do at that moment
local KEY, RUN, running, tried = {}, {}, {}, {}
for _, f in D.features do for i, o in f.o do if o.type == "key" then KEY[f.id] = i - 1 end end end
local TAKEN = { W = 1, A = 1, S = 1, D = 1, Q = 1, E = 1, Space = 1, LeftShift = 1, RightShift = 1, RightBracket = 1, Return = 1, Backspace = 1, Escape = 1, LeftMeta = 1, RightMeta = 1, LeftControl = 1, Up = 1, Down = 1, Left = 1, Right = 1, Unknown = 1 }
local function code(id) return Enum.KeyCode[val(id, KEY[id])] end
local function holds(id) local o = feats[id].o[KEY[id] + 2] return o ~= nil and o.name == "Key mode" and val(id, KEY[id] + 1) == "Hold" end
local function word(k)
	if k == Enum.KeyCode.LeftShift then return "Shift" end
	local ok, s = pcall(UIS.GetStringForKeyCode, UIS, k)
	return ok and s:match("^%S+$") and s:upper() or k.Name
end
function act.keyName(id) return L.listen == id and "Press a key" or word(code(id)) end
-- tap: started with a click, no switch needed (car functions). armed: their keys work too, while you sit in a car
act.tap, act.armed = {}, {}
function act.ready(id) return isOn(id) or act.armed[id] == true end
function act.active(id) return running[id] ~= nil and (running[id] == "Click" or act.ready(id)) end
function act.stopped(id) if running[id] then running[id] = nil runBinds() end end
local function stop(id)
	if not running[id] then return end
	act.stopped(id)
	if RUN[id] then pcall(RUN[id].stop) end
end
local function start(id, how)
	if RUN[id] and RUN[id].start() == false then return false end
	running[id] = how
	runBinds()
	return true
end
act.halt, act.holds = stop, holds
function act.begin(id) return start(id, "Click") end
-- Functions may share a key, but not while both are on
function act.clash(id, k)
	if not KEY[id] then return end
	k = k or code(id)
	local car = act.tap[id] -- car keys only work in a car and win there, so they only have to differ from each other
	for other in KEY do if other ~= id and not (act.twin and act.twin[id] == other) and act.tap[other] == car and (car or act.ready(other)) and code(other) == k then return word(k) .. " is already used by " .. feats[other].name .. ". Try another key." end end
end
function act.listen(id)
	L.listen = L.listen ~= id and id or nil
	runBinds()
end
function act.heard(k)
	local id = L.listen
	if not id then return false end
	if TAKEN[k.Name] and not (act.tap[id] and (k.Name == "Space" or k.Name == "LeftShift")) then say("Zeko or the game needs that key.") return true end
	local no = (act.tap[id] or act.ready(id)) and act.clash(id, k)
	if no then say(no) return true end
	stop(id)
	L.listen, tried[id] = nil, true -- the press that sets the key does not start it
	put(id, KEY[id], k.Name)
	save()
	runBinds()
	return true
end
function act.turned(id)
	if not KEY[id] then return end
	if not isOn(id) then return stop(id) end
	say(feats[id].name .. " is ready. " .. (holds(id) and "Hold " or "Press ") .. act.keyName(id) .. " to use it.")
end
local function mine(id, k) -- in a car its keys come first; the free camera needs Space and Shift itself
	if act.tap[id] then return not act.camera.flying() end
	for other in act.armed do if KEY[other] and code(other) == k then return false end end
	return true
end
function act.key(k)
	for id in KEY do
		if act.ready(id) and mine(id, k) and not holds(id) and code(id) == k then
			if RUN[id] and RUN[id].once then RUN[id].once() elseif running[id] then stop(id) say(feats[id].name .. " stopped.") elseif start(id, "Press") then say(feats[id].name .. " is on. " .. act.keyName(id) .. " stops it.") end
		end
	end
end
-- Asked every frame, so a key let go in another window can't get stuck
local function watch()
	local quiet = L.listen or UIS:GetFocusedTextBox() or game:GetService("GuiService").MenuIsOpen
	for id in KEY do
		local on_, hold_, click = act.ready(id), holds(id), running[id] == "Click"
		if not click and (not on_ or running[id] and (running[id] == "Hold") ~= hold_) then stop(id) end
		if on_ and hold_ then
			if not quiet and UIS:IsKeyDown(code(id)) and mine(id, code(id)) then
				if not running[id] and not tried[id] then tried[id] = true start(id, "Hold") end
			else
				tried[id] = nil
				if not click then stop(id) end
			end
		end
	end
end

-- Free camera
local fly
local STILL = { "W", "A", "S", "D", "Q", "E", "Space", "LeftShift", "Up", "Down", "Left", "Right" }
for i, k in STILL do STILL[i] = Enum.KeyCode[k] end
local function land()
	if not fly then return end
	local f = fly
	fly = nil
	pcall(CAS.UnbindAction, CAS, NAME)
	hold(f.cam, "CameraType", nil)
	f.cam.CFrame = f.from
	UIS.MouseBehavior = Enum.MouseBehavior.Default
	act.stopped("freecam")
end
local function takeOff()
	local cam = workspace.CurrentCamera
	local pitch, yaw = cam.CFrame:ToEulerAnglesYXZ()
	local r = root()
	local away = r and cam.CFrame.Position - r.Position or Vector3.new(0, 6, 14)
	fly = { cam = cam, from = cam.CFrame, pos = cam.CFrame.Position, pitch = pitch, yaw = yaw, toPitch = pitch, toYaw = yaw, speed = Vector3.zero, spin = math.atan2(away.X, away.Z), far = math.clamp(math.sqrt(away.X ^ 2 + away.Z ^ 2), 8, 80), high = math.clamp(away.Y, 1, 60) }
	fly.toFar, fly.toHigh = fly.far, fly.high
	CAS:BindActionAtPriority(NAME, function() return Enum.ContextActionResult.Sink end, false, Enum.ContextActionPriority.High.Value + 1, unpack(STILL))
end
RUN.freecam = { start = takeOff, stop = land }

local parts = {}
function parts.freecam(dt)
	if not fly then return end
	if not isOn("freecam") then return land() end
	local cam = workspace.CurrentCamera
	if cam ~= fly.cam then return land() end
	hold(cam, "CameraType", Enum.CameraType.Scriptable)
	local smooth = val("freecam", 4) / 100
	local k = smooth == 0 and 1 or ease(dt, 1.5 + 45 * (1 - smooth) ^ 2)
	local typing, menu = UIS:GetFocusedTextBox() ~= nil, not isShut or wheel.Visible or game:GetService("GuiService").MenuIsOpen
	local look = not menu or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
	UIS.MouseBehavior = not look and Enum.MouseBehavior.Default or menu and Enum.MouseBehavior.LockCurrentPosition or Enum.MouseBehavior.LockCenter
	local d = look and UIS:GetMouseDelta() or Vector2.zero
	local function key(name) return not typing and down(name) and 1 or 0 end
	local x, y, z = key("D") - key("A"), key("E") - key("Q"), key("W") - key("S")
	local speed = val("freecam", 3) * (key("LeftShift") == 1 and 3 or 1)
	local turnBy = math.rad(0.5)
	if val("freecam", 2) == "Circle me" then
		local r = root()
		if not r then return end
		fly.spin += math.rad(speed * 0.6) * dt - d.X * turnBy
		fly.toFar = math.clamp(fly.toFar - z * 20 * dt, 4, 200)
		fly.toHigh = math.clamp(fly.toHigh + (y * 20 + d.Y * 0.1 * (look and 1 or 0)) * dt, -20, 200)
		fly.far += (fly.toFar - fly.far) * k
		fly.high += (fly.toHigh - fly.high) * k
		local mid = r.Position + Vector3.new(0, 1.5, 0)
		cam.CFrame = CFrame.lookAt(mid + Vector3.new(math.sin(fly.spin) * fly.far, fly.high, math.cos(fly.spin) * fly.far), mid) * CFrame.Angles(0, 0, math.rad(val("freecam", 5)))
		fly.pos = cam.CFrame.Position
		fly.toPitch, fly.toYaw = cam.CFrame:ToEulerAnglesYXZ()
		fly.pitch, fly.yaw = fly.toPitch, fly.toYaw
		return
	end
	fly.toYaw -= d.X * turnBy
	fly.toPitch = math.clamp(fly.toPitch - d.Y * turnBy * 0.77, -1.5, 1.5)
	fly.yaw += (fly.toYaw - fly.yaw) * k
	fly.pitch += (fly.toPitch - fly.pitch) * k
	local turned = CFrame.fromEulerAnglesYXZ(fly.pitch, fly.yaw, 0)
	local go = turned.LookVector * z + turned.RightVector * x + Vector3.new(0, y, 0)
	if go.Magnitude > 1 then go = go.Unit end
	fly.speed = fly.speed:Lerp(go * speed, k)
	fly.pos += fly.speed * dt
	cam.CFrame = CFrame.new(fly.pos) * turned * CFrame.Angles(0, 0, math.rad(val("freecam", 5)))
end

-- First or third person, and how far you can scroll out
local settle, lastView, lastFar, body, bodyOf, ray = nil, nil, nil, {}, nil, RaycastParams.new()
local pass, passAt = {}, 0
ray.FilterType, ray.RespectCanCollide = Enum.RaycastFilterType.Exclude, true
function parts.view()
	local view = isOn("view") and val("view", 0) or nil
	local far, cam = val("view", 1), workspace.CurrentCamera
	if view ~= lastView or view and far ~= lastFar then
		-- Roblox keeps its own distance, so hold it at the new one for a moment and then let you scroll again
		if view == "Third" then settle = { till = os.clock() + 0.3, far = far }
		elseif lastView == "First" then settle = { till = os.clock() + 0.3, far = math.min(12, base(player, "CameraMaxZoomDistance")) } end
		lastView, lastFar = view, far
	end
	if settle and os.clock() > settle.till then settle = nil end
	hold(player, "CameraMode", view == "First" and Enum.CameraMode.LockFirstPerson or view and Enum.CameraMode.Classic or nil)
	local max = isOn("zoomout") and val("zoomout", 0) or nil
	if view == "Third" then max = math.max(max or base(player, "CameraMaxZoomDistance"), far) end
	if settle then max = settle.far end
	if settle then hold(player, "CameraMaxZoomDistance", max) hold(player, "CameraMinZoomDistance", settle.far)
	else hold(player, "CameraMinZoomDistance", nil) hold(player, "CameraMaxZoomDistance", max) end
	local r = root()
	if view ~= "Shoulder" or fly or not r then return end
	local c = player.Character
	if bodyOf ~= c then
		bodyOf, body, passAt = c, {}, 0
		for _, p in c:GetDescendants() do if p:IsA("BasePart") or p:IsA("Decal") then body[#body + 1] = p end end
		on(c.DescendantAdded, function(p) if bodyOf == c and (p:IsA("BasePart") or p:IsA("Decal")) then body[#body + 1] = p end end)
	end
	local cf = cam.CFrame.Rotation
	local head = r.Position + Vector3.new(0, 1.6, 0)
	local away = cf.RightVector * 2 + cf.UpVector * 0.5 - cf.LookVector * far
	-- Like Roblox's own camera: people and see-through parts never push it in
	if os.clock() > passAt then
		pass, passAt = {}, os.clock() + 1
		for _, p in Players:GetPlayers() do pass[#pass + 1] = p.Character end
		ray.FilterDescendantsInstances = pass
	end
	local hit = workspace:Raycast(head, away, ray)
	for _ = 1, 4 do
		if not hit or hit.Instance.Transparency < 0.25 then break end
		ray:AddToFilter(hit.Instance)
		hit = workspace:Raycast(head, away, ray)
	end
	if hit then away = away.Unit * math.max(hit.Distance - 0.5, 0.5) end
	cam.CFrame = cf + head + away
	local seen = away.Magnitude > 2 and 0 or 1
	for _, p in body do p.LocalTransparencyModifier = seen end
end

-- Field of view and the zoom key share one number, so they never fight
local wide, close, owner = nil, 1, nil
function parts.fov(dt)
	local cam = workspace.CurrentCamera
	if owner ~= cam then owner, wide = cam, nil end
	local held_ = act.active("zoom")
	local power = held_ and val("zoom", 2) or 1
	local mine = isOn("fov") and val("fov", 0) or nil
	if not mine and power == 1 and not wide then return end
	local game_ = base(cam, "FieldOfView")
	wide = wide or game_
	local k = ease(dt, 16)
	wide += ((mine or game_) - wide) * k
	close += (power - close) * k
	if not mine and power == 1 and close < 1.01 and math.abs(wide - game_) < 0.05 then
		wide, close = nil, 1
		hold(cam, "FieldOfView", nil)
		act.steady = nil
		return
	end
	hold(cam, "FieldOfView", math.deg(2 * math.atan(math.tan(math.rad(wide) / 2) / close)))
	act.steady = close > 1.01 and close or nil -- a steady hand while zoomed in: pages/controls.lua writes the mouse speed
end

-- Each part runs on its own: an error stops only that one
local ORDER, broken = { "view", "freecam", "fov" }, {}
Run:BindToRenderStep(NAME, Enum.RenderPriority.Camera.Value + 1, function(dt)
	if not workspace.CurrentCamera then return end
	watch()
	for _, id in ORDER do
		if not broken[id] then
			local ok, err = pcall(parts[id], dt)
			if not ok then broken[id] = err warn("Zeko camera, " .. id .. ": " .. tostring(err)) say(feats[id].name .. " doesn't work in this game.") if id == "freecam" then pcall(land) end end
		end
	end
end)
function act.cameraOff()
	Run:UnbindFromRenderStep(NAME)
	pcall(land)
	for prop, h in held do pcall(hold, h.o, prop, nil) end
end
act.hold, act.base, act.run = hold, base, RUN
act.camera = { broken = broken, parts = parts, order = ORDER, flying = function() return fly end }
end)()

---------------------------------------------------------------- player page: only your own character
;(function()
local Players, Mode = game:GetService("Players"), Enum.HumanoidStateType
local player, hold = Players.LocalPlayer, act.hold
local MOVES = { speed = true, jump = true, fly = true, noclip = true }
for id in MOVES do S.on[id] = nil end -- these never start by themselves after a join
local function me()
	local c = player.Character
	local h, r = c and c:FindFirstChildOfClass("Humanoid"), c and c:FindFirstChild("HumanoidRootPart")
	if h and r and h.Health > 0 then return h, r, c end
end
local active = act.active
local function down(k) return UIS:IsKeyDown(Enum.KeyCode[k]) end
local function typing() return UIS:GetFocusedTextBox() ~= nil end

local parts = act.camera.parts
function parts.speed()
	local h = me()
	if h then hold(h, "WalkSpeed", active("speed") and val("speed", 3) == "Normal" and val("speed", 2) or nil) end
end
local function leap() return math.sqrt(2 * workspace.Gravity * val("jump", 2)) end
function parts.jump()
	local h = me()
	if not h then return end
	local is, power = active("jump") and val("jump", 4) == "Normal", h.UseJumpPower
	local early = workspace.Gravity / 30 -- a jump keeps pushing for about 1/30 second, so ask for a little less
	hold(h, "JumpPower", is and power and math.sqrt(early ^ 2 + 2 * workspace.Gravity * val("jump", 2)) - early or nil)
	hold(h, "JumpHeight", is and not power and val("jump", 2) or nil)
end

-- Fly. Normal: two pushers on your own body, gone again when you land. Velocity and CFrame add nothing to it (see steps.fly)
local wing
local function strip() for _, o in wing.made do o:Destroy() end wing.made = {} end
local function land()
	if not wing then return end
	strip()
	local w = wing
	wing = nil
	hold(w.h, "PlatformStand", nil)
	if w.r.Parent then
		w.r.AssemblyLinearVelocity, w.r.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
		if w.h.Health > 0 then w.h:ChangeState(Mode.GettingUp) end
	end
	act.stopped("fly")
end
local function fit()
	strip()
	wing.method = val("fly", 4)
	if wing.method ~= "Normal" then return end
	local a = make("Attachment", wing.r)
	wing.go = make("LinearVelocity", wing.r, { Attachment0 = a, RelativeTo = Enum.ActuatorRelativeTo.World, ForceLimitsEnabled = false, VectorVelocity = wing.speed })
	wing.face = make("AlignOrientation", wing.r, { Attachment0 = a, Mode = Enum.OrientationAlignmentMode.OneAttachment, MaxTorque = math.huge, Responsiveness = 25, CFrame = wing.turn })
	wing.made = { wing.go, wing.face, a }
end
local function takeOff()
	local h, r = me()
	if not h then return false end
	if h.SeatPart then say("Stand up first.") return false end
	wing = { h = h, r = r, made = {}, speed = Vector3.zero, turn = r.CFrame.Rotation }
	fit()
end
act.run.fly = { start = takeOff, stop = land }
function parts.fly(dt)
	if not wing then return end
	local h, r = me()
	if r ~= wing.r or h.SeatPart then return land() end
	if wing.method ~= val("fly", 4) or wing.method == "Normal" and not wing.go.Parent then fit() end
	hold(h, "PlatformStand", true)
	local still = typing() or act.camera.flying() ~= nil
	local function key(k) return not still and down(k) and 1 or 0 end
	local turned = workspace.CurrentCamera.CFrame.Rotation
	local x, y, z = key("D") - key("A"), key("Space") - key("Q"), key("W") - key("S")
	local to = turned.LookVector * z + turned.RightVector * x + Vector3.new(0, y, 0)
	if to.Magnitude > 1 then to = to.Unit end
	wing.speed = wing.speed:Lerp(to * val("fly", 2) * (key("LeftShift") == 1 and 2 or 1), 1 - math.exp(-dt * 10))
	local look = turned.LookVector * Vector3.new(1, 0, 1)
	if val("fly", 3) == "Superhero" and wing.speed.Magnitude > 6 then -- head first, chest down
		local dir = wing.speed.Unit
		local chest = dir * dir.Y - Vector3.yAxis
		if chest.Magnitude < 0.1 then chest = look.Magnitude > 0.05 and look or wing.r.CFrame.LookVector end
		wing.turn = CFrame.lookAt(Vector3.zero, chest, dir)
	elseif not still and look.Magnitude > 0.05 then wing.turn = CFrame.lookAt(Vector3.zero, look) * CFrame.Angles(math.rad(-20 * math.clamp(z, 0, 1)), 0, 0) end
	if wing.method == "Normal" then wing.face.CFrame = wing.turn end
end

-- Walk through walls: Roblox makes parts solid again all the time, so this runs before every physics step
local soft, softOf, list_ = {}, nil, {}
local function solid()
	for p in soft do if p.Parent then p.CanCollide = true end end
	table.clear(soft)
end
on(Run.PreSimulation, function()
	local h, _, c = me()
	if not h or not active("noclip") or val("noclip", 2) ~= "Normal" then
		if next(soft) then solid() end
		return
	end
	if softOf ~= c then
		solid()
		softOf, list_ = c, {}
		for _, p in c:GetDescendants() do if p:IsA("BasePart") then list_[#list_ + 1] = p end end
		on(c.DescendantAdded, function(p) if softOf == c and p:IsA("BasePart") then list_[#list_ + 1] = p end end)
	end
	for _, p in list_ do if p.CanCollide then soft[p] = true p.CanCollide = false end end
end)

-- Anti-AFK: Roblox says when you stand still too long; one empty click tells it you are here
on(player.Idled, function()
	if not isOn("afk") then return end
	local user = game:GetService("VirtualUser")
	user:CaptureController()
	user:ClickButton2(Vector2.zero)
end)

for _, id in { "speed", "jump", "fly" } do table.insert(act.camera.order, id) end
local key = act.key
function act.key(k)
	key(k)
	if k == Enum.KeyCode.Space and active("jump") and val("jump", 3) == "On" and not wing and not act.camera.flying() then
		local h, r = me()
		if h and h:GetState() == Mode.Freefall then
			local v = r.AssemblyLinearVelocity
			r.AssemblyLinearVelocity = Vector3.new(v.X, leap(), v.Z)
		end
	end
end
local off = act.cameraOff
function act.cameraOff()
	pcall(land)
	pcall(solid)
	off()
end
act.player = { flying = function() return wing end, me = me, active = active, typing = typing }
end)()

---------------------------------------------------------------- player page: water, falling and staying safe
;(function()
local Players, Mode = game:GetService("Players"), Enum.HumanoidStateType
local player, P = Players.LocalPlayer, act.player
for _, id in { "water", "antivoid", "nofall", "shield", "airwalk", "clicktp", "back" } do S.on[id] = nil end -- off after a join, like the other movement
local steps, broken = {}, {}
local UP, FLAT = Vector3.yAxis, Vector3.new(1, 0, 1)
local ray, solidRay = RaycastParams.new(), RaycastParams.new()
ray.IgnoreWater, solidRay.RespectCanCollide = false, true
local function feet(h, r) return h.HipHeight + r.Size.Y / 2 end
local function free(h, r) return not P.flying() and not h.SeatPart and not r.Anchored end

-- Walk speed. CFrame moves you the missing bit itself, Velocity sets your body's speed (a pusher would tip you over). Both leave the game's own speed alone
local function wallAhead(r, move) return move.Magnitude > 0.001 and workspace:Blockcast(r.CFrame, Vector3.new(1.6, 2, 0.8), move + move.Unit * 0.7, solidRay) end
-- Brake for a wall and slide along it. Pushing into it at high speed throws you back or through it
local function slide(r, v, dt)
	if P.active("noclip") then return v end
	local brake = math.max(dt * 2, 1 / 30) -- one slow frame may not carry you through
	for _ = 1, 3 do
		local hit = wallAhead(r, v * brake * 1.5)
		if not hit then break end
		local into = v:Dot(hit.Normal)
		local most = math.max(hit.Distance - 0.2, 0) * math.abs(into) / v.Magnitude / brake
		if into >= -most then break end
		v -= hit.Normal * (into + most)
	end
	return v
end
local rushing, owed, wasAt, took = false, 0, nil, 0 -- owed: the distance the legs braked away, added to the next step
function steps.speed(dt, h, r)
	local how = h and P.active("speed") and free(h, r) and not h.PlatformStand and val("speed", 3)
	local moving = how == "Velocity" and h.MoveDirection.Magnitude > 0.05
	if rushing and not moving and r then r.AssemblyLinearVelocity *= UP end -- let go: stop, don't slide on
	rushing = moving
	if not moving then owed, wasAt = 0, nil end
	if not how or h.MoveDirection.Magnitude < 0.05 then return end
	if how == "CFrame" then
		local more, to = val("speed", 2) - h.WalkSpeed, h.MoveDirection
		if more <= 0 then return end
		r.CFrame += slide(r, to * more, dt) * FLAT * dt
	elseif how == "Velocity" then
		local want = val("speed", 2)
		if wasAt then
			local due, went = want * took, ((r.Position - wasAt) * FLAT).Magnitude
			owed = went > due * 0.3 and math.clamp(owed + due - went, 0, want * 0.03) or 0 -- hardly moved: that is a wall, not the legs
		end
		wasAt, took = r.Position, dt
		local to = slide(r, h.MoveDirection * (want + math.min(owed / dt, want)), dt)
		r.AssemblyLinearVelocity = Vector3.new(to.X, r.AssemblyLinearVelocity.Y, to.Z)
	end
end

-- Jump, Velocity: throws you up without using the game's own jump
local hop, hopped = nil, 0
local PUSH = 0.05
function steps.jump(_, h, r)
	if not h or not P.active("jump") or val("jump", 4) ~= "Velocity" or not free(h, r) or h.PlatformStand then hop = nil return end
	local now = os.clock()
	if not hop and now - hopped > 0.3 and h.FloorMaterial ~= Enum.Material.Air and UIS:IsKeyDown(Enum.KeyCode.Space) and not P.typing() then
		local g = workspace.Gravity
		hop, hopped = math.sqrt((g * PUSH) ^ 2 + 2 * g * val("jump", 2)) - g * PUSH, now
		h:ChangeState(Mode.Freefall)
	end
	if not hop then return end
	if now - hopped > PUSH then hop = nil return end
	local v = r.AssemblyLinearVelocity
	r.AssemblyLinearVelocity = Vector3.new(v.X, hop, v.Z)
end

function steps.fly(dt, h, r)
	local w = P.flying()
	if not w or not h or r ~= w.r then return end
	local speed = slide(r, w.speed, dt)
	if w.method == "Normal" then w.go.VectorVelocity = speed return end
	local turn, float = r.CFrame.Rotation:Lerp(w.turn, 1 - math.exp(-dt * 12)), UP * workspace.Gravity * dt / 2 -- float: holds you exactly level, half a step of falling
	local move = w.method == "CFrame" and speed * dt or Vector3.zero
	r.CFrame = CFrame.new(r.Position + move) * turn
	r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = w.method == "Velocity" and speed + float or float, Vector3.zero
end

-- Walk through walls, CFrame: finds the free spot behind the wall and puts you there
local room = OverlapParams.new()
room.RespectCanCollide = true
function steps.noclip(_, h, r, c)
	if not h or not P.active("noclip") or val("noclip", 2) ~= "CFrame" or h.SeatPart then return end
	local w = P.flying()
	local to = w and w.speed or h.MoveDirection
	if to.Magnitude < 0.1 then return end
	to = to.Unit
	local hit = workspace:Blockcast(r.CFrame, Vector3.new(1.6, 2, 0.8), to * 1.6, solidRay)
	if not hit or hit.Instance:IsA("Terrain") or not w and math.abs(hit.Normal.Y) > 0.7 then return end
	room.FilterDescendantsInstances = { c }
	for far = 2, 40 do
		local at = r.CFrame + to * far
		if #workspace:GetPartBoundsInBox(at, Vector3.new(2.2, 3.5, 2.2), room) == 0 then r.CFrame = at return end
	end
end

local pad
function steps.water(_, h, r)
	local y
	if h and P.active("water") and free(h, r) then
		local hit = workspace:Raycast(r.Position + UP * 4, UP * -(16 + feet(h, r)), ray)
		local name = hit and hit.Instance.Name:lower() or ""
		if hit and (hit.Material == Enum.Material.Water or name:find("water") and not name:find("fall") and not hit.Instance.CanCollide) then y = hit.Position.Y end
	end
	if not y then
		if pad then pad:Destroy() pad = nil end
		return
	end
	if not pad or not pad.Parent then pad = make("Part", workspace, { Anchored = true, Transparency = 1, CanQuery = false, CanTouch = false, CastShadow = false, Size = Vector3.new(12, 1, 12) }) end
	pad.CFrame = CFrame.new(r.Position.X, y - 0.5, r.Position.Z)
	if h:GetState() == Mode.Swimming then -- already in the water: step up on it
		r.CFrame += UP * math.max(y + feet(h, r) - r.Position.Y, 0)
		h:ChangeState(Mode.GettingUp)
	end
end

-- Anti-void: a few last safe spots, so a platform that is gone doesn't catch you twice
-- Air walk: a floor only you have. It catches you at the top of a jump, Q lowers it
local deck, level
function steps.airwalk(dt, h, r)
	if not h or not P.active("airwalk") or not free(h, r) then
		if deck then deck:Destroy() deck = nil end
		level = nil
		return
	end
	local v = r.AssemblyLinearVelocity
	local foot = r.Position.Y - feet(h, r)
	local lower = UIS:IsKeyDown(Enum.KeyCode.Q) and not P.typing() and not act.camera.flying()
	if not level or foot < level - 2.5 then
		level = foot
		if v.Y < 0 then r.AssemblyLinearVelocity = v * FLAT end
	elseif lower then level = math.max(level - 25 * dt, foot - 1.5)
	elseif v.Y <= 0 and foot > level + 0.5 then level = foot end
	if not deck or not deck.Parent then deck = make("Part", workspace, { Anchored = true, Transparency = 1, CanQuery = false, CanTouch = false, CastShadow = false, Size = Vector3.new(12, 1, 12) }) end
	deck.CFrame = CFrame.new(r.Position.X, level - 0.5, r.Position.Z)
end

local spots, safeOf, back = {}, nil, 0
function steps.antivoid(_, h, r)
	if not h or not isOn("antivoid") then
		if spots[1] then table.clear(spots) end
		return
	end
	if safeOf ~= r then safeOf = r table.clear(spots) end
	if not free(h, r) then return end
	local at = r.Position
	if h.FloorMaterial ~= Enum.Material.Air then
		local last = spots[#spots]
		if last and (last.Position - at).Magnitude < 6 then return end
		local hit = workspace:Raycast(at, UP * -(feet(h, r) + 2), solidRay)
		if hit and hit.Instance.Anchored then
			spots[#spots + 1] = r.CFrame
			if #spots > 6 then table.remove(spots, 1) end
		end
		return
	end
	local last = spots[#spots]
	if not last or r.AssemblyLinearVelocity.Y > -20 then return end
	local lost = at.Y < workspace.FallenPartsDestroyHeight + 80
	if not lost and not workspace.StreamingEnabled and at.Y < last.Y - 40 then lost = not workspace:Raycast(at, UP * -5000, solidRay) end
	if not lost then return end
	if os.clock() - back < 4 and #spots > 1 then spots[#spots] = nil last = spots[#spots] end
	back = os.clock()
	if val("antivoid", 0) == "Bounce" then
		local v = r.AssemblyLinearVelocity
		r.AssemblyLinearVelocity = Vector3.new(v.X, math.sqrt(2 * workspace.Gravity * (last.Y + 40 - at.Y)), v.Z)
		return
	end
	r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
	r.CFrame = CFrame.new(last.Position + UP * 2) * last.Rotation
end

-- No fall damage: the closer the ground, the slower you may fall
local falling
function steps.nofall(_, h, r)
	if not h or not isOn("nofall") or not free(h, r) or h.FloorMaterial ~= Enum.Material.Air then falling = nil return end
	local v = r.AssemblyLinearVelocity
	if v.Y < -60 then falling = true elseif v.Y > -1 then falling = nil end
	if not falling then return end
	local hit = workspace:Raycast(r.Position, UP * -(feet(h, r) + math.max(-v.Y, 60) / 6), solidRay)
	if not hit then return end
	local most = 12 + math.max(hit.Distance - feet(h, r), 0) * 6
	if -v.Y > most then r.AssemblyLinearVelocity = Vector3.new(v.X, -most, v.Z) end
end

-- Kill-part shield: whole words only, so "Skill" isn't "kill"
local WORDS = { "kill", "lava", "death", "dead", "acid", "spike", "trap", "damage", "hurt", "toxic", "laser" }
local shut, shielding = {}, false
local function deadly(name)
	for word in name:gsub("(%l)(%u)", "%1 %2"):lower():gmatch("%a+") do
		if word:sub(1, 8) ~= "trapdoor" then
			for _, w in WORDS do if word:sub(1, #w) == w then return true end end
		end
	end
	return false
end
local function guard(p)
	if not p:IsA("BasePart") or not p.CanTouch or not (deadly(p.Name) or p.Parent and p.Parent ~= workspace and deadly(p.Parent.Name)) then return end
	for _, one in Players:GetPlayers() do if one.Character and p:IsDescendantOf(one.Character) then return end end
	shut[p] = true
	p.CanTouch = false
end
local function open()
	shielding = false
	for p in shut do if p.Parent then p.CanTouch = true end end
	table.clear(shut)
end
function steps.shield()
	if isOn("shield") == shielding then return end
	if shielding then return open() end
	shielding = true
	task.spawn(function() -- a big map in small bites, so nothing stutters
		for i, p in workspace:GetDescendants() do
			if not shielding then return end
			guard(p)
			if i % 3000 == 0 then task.wait() end
		end
	end)
end
on(workspace.DescendantAdded, function(p) if shielding then task.defer(function() if shielding and p.Parent then guard(p) end end) end end)

-- Anti-fling: other players go through you, and a sudden push next to one is undone
local ghosts, before = {}, nil
local function firm()
	for p in ghosts do if p.Parent then p.CanCollide = true end end
	table.clear(ghosts)
end
function steps.antifling(_, h, r)
	if not isOn("antifling") then
		if next(ghosts) then firm() end
		before = nil
		return
	end
	local close = false
	for _, one in Players:GetPlayers() do
		local c = one ~= player and one.Character
		if c then
			for _, p in c:GetChildren() do if p:IsA("BasePart") and p.CanCollide then ghosts[p] = true p.CanCollide = false end end
			local o = r and c:FindFirstChild("HumanoidRootPart")
			if o and (o.Position - r.Position).Magnitude < 20 then close = true end
		end
	end
	if not h or not free(h, r) then before = nil return end
	local v = r.AssemblyLinearVelocity
	if close and before and v.Magnitude > 150 and (v - before).Magnitude > 100 then
		r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = before, Vector3.zero
	else
		before = v
	end
	if close and r.AssemblyAngularVelocity.Magnitude > 40 then r.AssemblyAngularVelocity = Vector3.zero end
end

local stand, was
local function limp()
	if stand and stand.Parent then for st, is in was do stand:SetStateEnabled(st, is) end end
	stand = nil
end
function steps.antiragdoll(_, h, r)
	if not h or not isOn("antiragdoll") then return limp() end
	if stand ~= h then
		limp()
		stand, was = h, {}
		for _, st in { Mode.FallingDown, Mode.Ragdoll } do was[st] = h:GetStateEnabled(st) h:SetStateEnabled(st, false) end
	end
	if not free(h, r) then return end
	local st, down = h:GetState(), h.PlatformStand
	if down then h.PlatformStand = false end
	if down or st == Mode.FallingDown or st == Mode.Ragdoll or st == Mode.Physics then h:ChangeState(Mode.GettingUp) end
end

-- Teleports: a click, or where you died
local function travel(cf)
	local h, r = P.me()
	if not h then return end
	if h.SeatPart then return say("Stand up first.") end
	task.spawn(function()
		if workspace.StreamingEnabled and (cf.Position - r.Position).Magnitude > 200 then pcall(player.RequestStreamAroundAsync, player, cf.Position, 3) end -- load the ground there first
		if not r.Parent then return end
		level = nil
		r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
		r.CFrame = cf
	end)
	return true
end
on(UIS.InputBegan, function(input, taken)
	if taken or input.UserInputType ~= Enum.UserInputType.MouseButton1 or not P.active("clicktp") then return end
	Run.RenderStepped:Wait() -- the mouse position can be one frame late
	local h, r = P.me()
	local cam, at = workspace.CurrentCamera, UIS:GetMouseLocation()
	if not h or not cam then return end
	local look = cam:ViewportPointToRay(at.X, at.Y)
	local hit = workspace:Raycast(look.Origin, look.Direction * 5000, solidRay)
	if not hit then return say("Nothing there to stand on.") end
	local up = hit.Normal.Y > 0.5 and feet(h, r) + 0.2 or 0
	travel(CFrame.new(hit.Position + UP * up + (up == 0 and hit.Normal * 2.5 or Vector3.zero)) * r.CFrame.Rotation)
end)

-- Where you last stood, a moment before you died. Always kept, so it also works when you switch it on afterwards
local stood, older, stoodAt, grave = nil, nil, 0, nil
on(Run.Heartbeat, function()
	local h, r = P.me()
	if not h or os.clock() - stoodAt < 0.5 or h.FloorMaterial == Enum.Material.Air and not P.flying() then return end
	older, stood, stoodAt = stood, r.CFrame, os.clock()
end)
local function goBack() if not grave then return say("You haven't died yet.") end travel(grave) end
act.run.back = { once = goBack }
act.travel, act.slide = travel, slide
local function life(c)
	older, stood = nil, nil
	local h = c:WaitForChild("Humanoid", 10)
	if h then on(h.Died, function() grave = older or stood or grave end) end
end
on(player.CharacterAdded, function(c)
	life(c)
	if not grave or not isOn("back") or val("back", 1) ~= "By itself" then return end
	c:WaitForChild("HumanoidRootPart", 10)
	task.wait(0.5) -- the game puts you at the spawn first
	if player.Character == c then travel(grave) end
end)
if player.Character then task.spawn(life, player.Character) end

-- Instant interact: takes the waiting time off E buttons near you, and gives it back
local prompts, shown = {}, {}
local function quick(p) if prompts[p] == nil and p.HoldDuration > 0 then prompts[p] = p.HoldDuration p.HoldDuration = 0 end end
local function slow() for p, t in prompts do if p.HoldDuration == 0 then p.HoldDuration = t end end table.clear(prompts) end
local Prompts = game:GetService("ProximityPromptService")
on(Prompts.PromptShown, function(p) shown[p] = true if isOn("instant") then quick(p) end end)
on(Prompts.PromptHidden, function(p) shown[p] = nil end)
function steps.instant()
	if isOn("instant") then for p in shown do quick(p) end elseif next(prompts) then slow() end
end

on(Run.PreSimulation, function(dt)
	local h, r, c = P.me()
	local skip = { c, workspace.CurrentCamera }
	ray.FilterDescendantsInstances, solidRay.FilterDescendantsInstances = skip, skip
	for id, step in steps do
		if not broken[id] then
			local ok, err = pcall(step, dt, h, r, c)
			if not ok then broken[id] = err warn("Zeko player, " .. id .. ": " .. tostring(err)) say(feats[id].name .. " doesn't work in this game.") end
		end
	end
end)
local off = act.cameraOff
function act.cameraOff()
	for _, f in { open, firm, limp, slow } do pcall(f) end
	if deck then deck:Destroy() end
	if pad then pad:Destroy() end
	off()
end
P.safe = { broken = broken, deadly = deadly, spots = spots, shut = shut, ghosts = ghosts }
end)()

---------------------------------------------------------------- more pages: one file each in roblox/pages, put here by tools/roblox.mjs
act.off = {} -- what a page does when Zeko stops
do local ok, err = pcall(function()
-- Shared by the pages below it. File names decide the order, so this one starts with 0

-- Remembers the game's own value of a property, also when the game changes it meanwhile
local function near(a, b)
	if typeof(a) == "number" and typeof(b) == "number" then return math.abs(a - b) < 0.01 end
	if typeof(a) == "Color3" and typeof(b) == "Color3" then return math.abs(a.R - b.R) + math.abs(a.G - b.G) + math.abs(a.B - b.B) < 0.01 end
	return a == b
end
local kept = {}
local function base(id, o, prop)
	local h = kept[id] and kept[id][o] and kept[id][o][prop]
	if h and near(o[prop], h.set) then return h.base end
	return o[prop]
end
local function keep(id, o, prop, want)
	local mine = kept[id] or {}
	kept[id] = mine
	local all = mine[o] or {}
	mine[o] = all
	local h, now = all[prop], o[prop]
	if not h then h = { base = now } all[prop] = h elseif not near(now, h.set) then h.base = now end
	if not near(now, want) then o[prop] = want end
	h.set = o[prop]
end
local function release(id)
	for o, all in kept[id] or {} do for prop, h in all do pcall(function() if near(o[prop], h.set) then o[prop] = h.base end end) end end
	kept[id] = nil
end
local function forget(id, o) if kept[id] then kept[id][o] = nil end end

-- Work for each frame. Switched off it costs one look at the switch, and everything it held goes back
local function part(id, run, off)
	local was = false
	act.camera.parts[id] = function(dt)
		if isOn(id) then run(dt, not was) was = true elseif was then was = false release(id) if off then off() end end
	end
	table.insert(act.camera.order, id)
end

-- Calls check for everything in the game and for what comes later. Gives back a function that stops it
local function sweep(check, done_)
	local going = true
	local c = workspace.DescendantAdded:Connect(function(o) task.defer(function() if going and o.Parent then pcall(check, o) end end) end)
	task.spawn(function()
		for i, o in workspace:GetDescendants() do
			if i % 4000 == 0 then task.wait() end
			if not going then return end
			check(o)
		end
		if done_ then done_() end
	end)
	return function() going = false c:Disconnect() end
end
act.kit = { base = base, keep = keep, release = release, forget = forget, part = part, sweep = sweep }
act.off[#act.off + 1] = function() for id in kept do release(id) end end

end) into = binds if not ok then warn("Zeko page 0-shared.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Controls page: the mouse, walking and clicking
local Players, V, Gui = game:GetService("Players"), game:GetService("VirtualInputManager"), game:GetService("GuiService")
local player, hold, base, active = Players.LocalPlayer, act.hold, act.base, act.active
local parts, order = act.camera.parts, act.camera.order
local function add(id, f) parts[id] = f order[#order + 1] = id end
for _, id in { "autowalk", "autoclick" } do S.on[id] = nil end -- off after a join, like movement
local function me()
	local c = player.Character
	local h = c and c:FindFirstChildOfClass("Humanoid")
	if h and h.Health > 0 then return h end
end
local function down(k) return UIS:IsKeyDown(Enum.KeyCode[k]) end
local function menus() return not isShut or wheel.Visible or Gui.MenuIsOpen end

-- Shift lock. The mouse is free again while a menu is open, so you can click
local Set, locked = UserSettings():GetService("UserGameSettings"), false
local function free()
	if not locked then return end
	locked = false
	hold(Set, "RotationType", nil)
	local h = me()
	if h then hold(h, "CameraOffset", nil) end
	UIS.MouseBehavior = Enum.MouseBehavior.Default
end
act.run.shiftlock = { start = function() end, stop = free }
add("shiftlock", function()
	if not active("shiftlock") or menus() or act.camera.flying() then return free() end
	local h, cam = me(), workspace.CurrentCamera
	locked = true
	UIS.MouseBehavior = Enum.MouseBehavior.LockCenter
	hold(Set, "RotationType", Enum.RotationType.CameraRelative)
	if h then hold(h, "CameraOffset", (cam.CFrame.Position - cam.Focus.Position).Magnitude > 1 and Vector3.new(1.75, 0, 0) or nil) end
end)

-- Auto walk runs after Roblox's own controls, so it has the last word
local clear, way = false, Vector3.new(0, 0, -1)
act.run.autowalk = { start = function() clear = false end, stop = function() end }
add("autowalk", function()
	if not active("autowalk") then return end
	local typing = UIS:GetFocusedTextBox() ~= nil
	local touched = not typing and (down("W") or down("S") or down("Up") or down("Down"))
	if not touched then clear = true elseif clear and not act.camera.flying() then act.stopped("autowalk") return say("Auto walk stopped.") end
	local h, cam = me(), workspace.CurrentCamera
	if not h then return end
	if not act.camera.flying() then -- the free camera looks elsewhere: keep going the same way
		local side = typing and 0 or (down("D") and 1 or 0) - (down("A") and 1 or 0)
		local _, yaw = cam.CFrame:ToEulerAnglesYXZ()
		way = CFrame.Angles(0, yaw, 0):VectorToWorldSpace(Vector3.new(side, 0, -1).Unit)
	end
	h:Move(way)
end)

-- Auto clicker. It never clicks a button of Roblox itself, of Zeko, or anything while a Robux window is open
local Core = game:GetService("CoreGui")
local PAY = { "PurchasePromptApp", "BulkPurchaseApp", "CommercePurchaseApp", "InExperienceDetailsPromptApp", "RobloxPromptGui" }
local paying, askedAt = false, 0
local function visible(o) while o and o ~= Core do if o:IsA("GuiObject") and not o.Visible or o:IsA("LayerCollector") and not o.Enabled then return false end o = o.Parent end return true end
local function robux()
	if os.clock() - askedAt < 0.1 then return paying end
	askedAt, paying = os.clock(), false
	for _, name in PAY do
		local g = Core:FindFirstChild(name)
		if g then for _, d in g:GetDescendants() do if d:IsA("GuiButton") and visible(d) then paying = true return true end end end
	end
	return false
end
local function onButton(m, onGame) -- onGame: a button of the game lies there, so an advert behind it doesn't count
	local ok, all = pcall(function() return Core:GetGuiObjectsAtPosition(m.X, m.Y - INSET) end)
	for _, o in ok and all or {} do if (o:IsA("GuiButton") or o:IsA("TextBox")) and not (onGame and o:FindFirstAncestor("AdGuiInteractivityControls")) then return true end end
	for b in clicks do if b.Parent and under(b, m) and shown(b, m, gui) then return true end end -- Zeko's own: some executors hide it in a folder that can't be asked
	return under(pill, m) and pill.Visible
end
act.clicks = { robux = robux, onButton = onButton, menus = menus } -- the macros use the same care
local wait_, held_ = 0, nil
local function lift() if held_ then V:SendMouseButtonEvent(held_.X, held_.Y, 0, false, game, 0) held_ = nil end end
act.run.autoclick = { start = function() wait_ = 0 end, stop = lift }
add("autoclick", function(dt)
	if held_ then lift() end
	if not active("autoclick") then return end
	wait_ -= dt
	if wait_ > 0 then return end
	local m = UIS:GetMouseLocation()
	if menus() or UIS:GetFocusedTextBox() or active("clicktp") or robux() or onButton(m) then return end
	wait_ = math.max(wait_ + 1 / val("autoclick", 2), 0)
	held_ = m
	V:SendMouseButtonEvent(m.X, m.Y, 0, true, game, 0)
end)
act.off[#act.off + 1] = function() lift() free() end

-- Mouse speed, kept for each game. The zoom key slows the mouse through the same number
local GAME = tostring(game.GameId)
do
	local mine = type(S.per[GAME]) == "table" and S.per[GAME].mouse
	if type(mine) ~= "table" then mine = {} end
	S.on.sensitivity, S.val["sensitivity.0"] = mine[1] == true or nil, mine[2] or nil
end
local lastOn, lastSpeed = isOn("sensitivity"), val("sensitivity", 0)
add("sensitivity", function()
	local is, v_ = isOn("sensitivity"), val("sensitivity", 0)
	if is ~= lastOn or v_ ~= lastSpeed then
		lastOn, lastSpeed = is, v_
		if type(S.per[GAME]) ~= "table" then S.per[GAME] = {} end
		S.per[GAME].mouse = { is, v_ }
		save()
	end
	local k = (is and v_ / 100 or 1) / (act.steady or 1)
	hold(UIS, "MouseDeltaSensitivity", k ~= 1 and base(UIS, "MouseDeltaSensitivity") * k or nil)
end)

end) into = binds if not ok then warn("Zeko page controls.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Home page: Everything off, and the functions you pinned with the star. (Settings for each game are kept in saveNow in zeko.lua)
-- A pinned function is the real row or tile, so it does exactly the same as on its own page
local OWN = { appearance = true, settings = true, home = true }

function act.star(parent, f, props)
	if f.page == "home" or not feats[f.id] then return end
	local b = make("TextButton", parent, { Size = px(30, 36), ZIndex = 4 })
	for k, x in props or {} do b[k] = x end
	local pic = icon(b, D.icon.star, 17, { Position = dim(0.5, -8.5, 0.5, -8.5) })
	local function pinned() return table.find(S.fav, f.id) end
	local over = props ~= nil -- in an opened panel it always shows; in a row while the mouse is there
	local function draw()
		local n = (pinned() and D.icon.starred or D.icon.star) - 1
		pic.ImageRectOffset = Vector2.new(D.cell * (n % D.across), D.cell * (n // D.across))
		pic.ImageColor3 = pinned() and L.acc or L.dim pic.ImageTransparency = (pinned() or over or S.open == f.id) and 0 or 1
	end
	bind(draw)
	press(b, function()
		local i = pinned()
		if i then table.remove(S.fav, i) else S.fav[#S.fav + 1] = f.id end
		save()
		redraw()
		say(i and f.name .. " is off Home." or f.name .. " is on Home now.")
	end)
	return b, function(is) over = is or props ~= nil draw() end
end

-- Stops every function and gives the game back. The settings, the look, Anti-AFK and the car buttons stay
function act.allOff()
	local n = 0
	for _, f in D.features do
		if not OWN[f.page] and not f.fixed and f.id ~= "cardock" then
			if act.tap[f.id] then
				if act.active(f.id) then act.halt(f.id) n += 1 end
			elseif isOn(f.id) then
				S.on[f.id] = false
				act.turned(f.id)
				n += 1
			end
		end
	end
	save()
	apply()
	redraw()
	say(n == 0 and "Nothing was on." or "Everything is off. Your settings are kept.")
end
act.run.alloff = { once = act.allOff }

function act.pinned()
	local head = make("Frame", rows, { Size = dim(1, -2, 0, 24), LayoutOrder = nextOrder() })
	text(head, 13, "medium", "dim", { Text = "Favourites", Position = px(3, 2), Size = UDim2.fromScale(1, 1) })
	local n = 0
	for _, id in S.fav do
		local f = feats[id]
		if f then n += 1 if f.group and act.tiles then act.tiles(f) else row(f) end end
	end
	if act.tiles then act.tiles() end
	if n == 0 then text(rows, 14, "normal", "dim", { Text = "Click the star next to a function to put it here.", Size = dim(1, 0, 0, 56), TextXAlignment = Enum.TextXAlignment.Center, TextWrapped = true, LayoutOrder = nextOrder() }) end
end

end) into = binds if not ok then warn("Zeko page home.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Performance page: the FPS limit and fewer effects
local kit = act.kit
local Light, Terrain = game:GetService("Lighting"), workspace.Terrain

-- FPS limit. The one Roblox had comes back when both are off
local own, now, away = nil, nil, false
on(UIS.WindowFocusReleased, function() away = true end)
on(UIS.WindowFocused, function() away = false end)
local function limit()
	if type(setfpscap) ~= "function" then return end
	local want = away and isOn("background") and val("background", 0) or isOn("fpscap") and val("fpscap", 0) or nil
	if away and isOn("background") and isOn("fpscap") then want = math.min(want, val("fpscap", 0)) end
	if want == now then return end
	if not now then own = type(getfpscap) == "function" and getfpscap() or 240 end
	now = want
	setfpscap(want or own)
end
act.camera.parts.fpscap = limit
table.insert(act.camera.order, "fpscap")
act.off[#act.off + 1] = function() if now then now = nil setfpscap(own) end end

-- Fewer effects
local FX = { BlurEffect = 1, BloomEffect = 1, SunRaysEffect = 1, DepthOfFieldEffect = 1 }
local SMALL = { ParticleEmitter = 1, Trail = 1, Beam = 1, Smoke = 1, Fire = 1, Sparkles = 1 }
local list_, at, halt, looked = {}, 0, nil, 0
local function stopAll()
	if halt then halt() halt = nil end
	table.clear(list_)
	at = 0
end
kit.part("presets", function()
	kit.keep("presets", Light, "GlobalShadows", false)
	if os.clock() - looked > 0.5 then
		looked = os.clock()
		kit.keep("presets", Terrain, "WaterWaveSize", 0)
		kit.keep("presets", Terrain, "WaterReflectance", 0)
		for _, from in { Light, workspace.CurrentCamera } do
			for _, e in from:GetChildren() do if FX[e.ClassName] and e ~= frost and e.Enabled then kit.keep("presets", e, "Enabled", false) end end
		end
	end
	local strong = val("presets", 0) == "Strong"
	if strong and not halt then halt = kit.sweep(function(o) if SMALL[o.ClassName] then list_[#list_ + 1] = o end end)
	elseif not strong and halt then
		stopAll()
		kit.release("presets") -- everything back; the light part starts again next frame
		looked = 0
		return
	end
	for _ = 1, math.min(200, #list_) do -- a slice each frame, so a big game never stutters
		at = at % #list_ + 1
		local o = list_[at]
		if not o.Parent then
			kit.forget("presets", o)
			list_[at] = list_[#list_]
			list_[#list_] = nil
			if #list_ == 0 then at = 0 break end
			at -= 1
		elseif o.Enabled then kit.keep("presets", o, "Enabled", false) end
	end
end, stopAll)
act.off[#act.off + 1] = function() if halt then halt() end end

end) into = binds if not ok then warn("Zeko page performance.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Screen page: small things on top of the game. They take the menu's own look, and clicks go through them while you play
local parts, order = act.camera.parts, act.camera.order

-- A part you can drag while the menu is open. Its place is kept in S.at
local function float(id, x, y, size)
	local f = make("Frame", gui, { AnchorPoint = Vector2.new(0.5, 0.5), AutomaticSize = AUTO.XY, Visible = false, ZIndex = 0 }) -- behind the menu
	local scale, grab = make("UIScale", f), nil
	local function put_()
		local p = S.at[id]
		if type(p) ~= "table" or type(p[1]) ~= "number" or type(p[2]) ~= "number" then p = { x, y } end
		local w, h = f.AbsoluteSize.X / 2 + 10, f.AbsoluteSize.Y / 2 + 10 -- never off the screen
		f.Position = px(math.clamp(p[1] * view.X, w, math.max(w, view.X - w)), math.clamp(p[2] * view.Y, h, math.max(h, view.Y - h)))
	end
	on(f:GetPropertyChangedSignal("AbsoluteSize"), put_)
	f.InputBegan:Connect(function(input)
		if isShut or input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
		Run.RenderStepped:Wait() -- the position is one frame late
		local m = UIS:GetMouseLocation()
		grab = { m.X, m.Y, f.Position.X.Offset, f.Position.Y.Offset }
	end)
	bind(function() f.Visible = isOn(id) scale.Scale = L.ui * (size and size() or 1) put_() end)
	return f, function()
		f.Active = not isShut
		if not grab then return end
		if isShut or not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then grab = nil return save() end
		local m = UIS:GetMouseLocation()
		S.at[id] = { (grab[3] + m.X - grab[1]) / view.X, (grab[4] + m.Y - grab[2]) / view.Y }
		put_()
		S.at[id] = { f.Position.X.Offset / view.X, f.Position.Y.Offset / view.Y }
	end
end

act.float = float

-- Crosshair. The same drawing is the preview in its row
local COLOURS = { White = WHITE, Green = rgb(70, 255, 110), Red = rgb(255, 60, 60) }
local function cross(parent)
	local mid = make("Frame", parent, { Position = UDim2.fromScale(0.5, 0.5), ZIndex = 3 })
	local dot, ring, bars = make("Frame", mid, { AnchorPoint = Vector2.new(0.5, 0.5) }), make("Frame", mid, { AnchorPoint = Vector2.new(0.5, 0.5) }), {}
	corner(dot, FULL)
	corner(ring, FULL)
	local thick = make("UIStroke", ring, { Thickness = 2 })
	local outside = make("UIStroke", dot, { Name = "Aim", Thickness = 1, Color = BLACK, Transparency = 0.45 })
	for i = 1, 4 do
		bars[i] = make("Frame", mid, { AnchorPoint = Vector2.new(0.5, 0.5) })
		make("UIStroke", bars[i], { Name = "Aim", Thickness = 1, Color = BLACK, Transparency = 0.45 })
	end
	bind(function()
		local shape, size, c = val("crosshair", 1), val("crosshair", 2), COLOURS[val("crosshair", 3)] or L.acc
		dot.BackgroundTransparency, dot.BackgroundColor3 = shape == "Cross" and 1 or 0, c
		dot.Visible, outside.Enabled = shape ~= "Cross", shape ~= "Cross"
		local d = shape == "Dot" and math.max(3, size * 0.5) or 3
		dot.Size = px(d, d)
		ring.Visible, ring.Size, thick.Color = shape == "Circle", px(size * 1.6, size * 1.6), c
		local gap, long = math.max(2, math.round(size * 0.3)), math.round(size * 0.7)
		for i, b in bars do
			local side = i % 2 == 1 and -1 or 1
			local at = side * (gap + long / 2)
			b.Visible, b.BackgroundTransparency, b.BackgroundColor3 = shape == "Cross", 0, c
			b.Size = i < 3 and px(long, 2) or px(2, long)
			b.Position = i < 3 and px(at, 0) or px(0, at)
		end
	end)
	return mid
end
local aim = make("Frame", gui, { Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 0 })
cross(aim)
bind(function() aim.Visible = isOn("crosshair") end)
function special.preview(parent)
	local f = make("Frame", parent, { Size = dim(1, 0, 0, 84), LayoutOrder = nextOrder() })
	surface(f, 0.55, "box")
	cross(f)
end

-- FPS, ping and speed
do
	local f, follow = float("stats", 0.09, 0.96)
	surface(f, 0.72, "row")
	local inside = make("Frame", f, { AutomaticSize = AUTO.X, ZIndex = 2 })
	bind(function() inside.Size = px(0, math.round(34 * L.ts)) end)
	list(inside, 12, true)
	make("UIPadding", inside, { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) })
	local cells = {}
	for i, name in { "fps", "ping", "speed" } do
		local c = make("Frame", inside, { AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0), LayoutOrder = i })
		list(c, 4, true)
		local n = text(c, 15, "semi", "ink", { Size = dim(0, 0, 1, 0), LayoutOrder = 1, TextXAlignment = Enum.TextXAlignment.Right, Text = "0" })
		bind(function() n.Size = dim(0, 30 * L.ts, 1, 0) end) -- a steady width, so nothing jumps around
		cells[name] = { c, n, text(c, 13, "normal", "dim", { Size = dim(0, 0, 1, 0), AutomaticSize = AUTO.X, LayoutOrder = 2 }) }
	end
	local UNIT = { mph = 0.28 * 2.23694, ["km/h"] = 0.28 * 3.6, studs = 1 }
	bind(function()
		local show_ = val("stats", 0)
		cells.fps[3].Text, cells.ping[3].Text, cells.speed[3].Text = "FPS", "ms", val("stats", 1)
		cells.ping[1].Visible, cells.speed[1].Visible = show_ ~= "FPS", show_ == "All"
	end)
	local ping
	pcall(function() ping = game:GetService("Stats").Network.ServerStatsItem["Data Ping"] end)
	local count, since_ = 0, os.clock()
	local player = game:GetService("Players").LocalPlayer
	function parts.stats()
		if not f.Visible then return end
		follow()
		count += 1
		local gone = os.clock() - since_
		if gone < 0.25 then return end
		cells.fps[2].Text = tostring(math.round(count / gone))
		count, since_ = 0, os.clock()
		cells.ping[2].Text = tostring(math.round(ping and ping:GetValue() or player:GetNetworkPing() * 1000))
		local r = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		cells.speed[2].Text = tostring(r and math.round(r.AssemblyLinearVelocity.Magnitude * UNIT[val("stats", 1)]) or 0)
	end
	order[#order + 1] = "stats"
end

-- The keys you press
do
	local f, follow = float("keysview", 0.09, 0.82, function() return val("keysview", 1) / 100 end)
	local box = make("Frame", f, { Size = px(130, 130) })
	local pressed, mine, keys = {}, {}, {}
	into = mine -- redrawn by itself, so a key press doesn't redraw the whole menu
	local function key(name, words, x, y, w, h)
		local mode = function() return pressed[name] and "acc" or "row" end
		local k = make("Frame", box, { Position = px(x, y), Size = px(w, h) })
		surface(k, 0.55, mode)
		text(k, 14, "semi", onTint(mode), { Text = words, Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center })
		keys[name] = k
	end
	key("W", "W", 45, 0, 40, 40)
	key("A", "A", 0, 45, 40, 40)
	key("S", "S", 45, 45, 40, 40)
	key("D", "D", 90, 45, 40, 40)
	key("LeftShift", "Shift", 0, 90, 58, 40)
	key("Space", "Space", 63, 90, 67, 40)
	key("MouseButton1", "L", 140, 0, 40, 85)
	key("MouseButton2", "R", 185, 0, 40, 85)
	into = binds
	local function draw() for _, g in mine do g() end end
	bind(function()
		local mouse = val("keysview", 0) == "Keys and mouse"
		keys.MouseButton1.Visible, keys.MouseButton2.Visible = mouse, mouse
		box.Size = px(mouse and 225 or 130, 130)
		draw()
	end)
	function parts.keysview()
		if not f.Visible then return end
		follow()
		local typing, new = UIS:GetFocusedTextBox() ~= nil, false -- what you type stays private
		for name in keys do
			local is
			if name:sub(1, 5) == "Mouse" then is = UIS:IsMouseButtonPressed(Enum.UserInputType[name]) else is = not typing and UIS:IsKeyDown(Enum.KeyCode[name]) end
			if (pressed[name] or false) ~= is then pressed[name], new = is, true end
		end
		if new then draw() end
	end
	order[#order + 1] = "keysview"
end

end) into = binds if not ok then warn("Zeko page screen.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Vehicle page: driving, flying and the speed display. Ideas from Future Hub, made for a keyboard.
-- vehicle2-autopilot.lua and vehicle3-walls.lua use act.car from here
local Players, V, CAS = game:GetService("Players"), game:GetService("VirtualInputManager"), game:GetService("ContextActionService")
local player, active, FLAT = Players.LocalPlayer, act.active, Vector3.new(1, 0, 1)
local ALL = { "carfly", "roadster", "cartrick", "carboost", "carnitro", "speedhold", "carbrake", "carsharp", "carcorner", "cargrip", "unstuck", "seatlock", "carwalls", "cardash", "carrec", "autopilot", "carmark", "donut", "wheelie", "twowheels", "cardance" }
for _, id in { "carfly", "roadster", "cartrick", "carboost", "carnitro", "speedhold", "carbrake", "unstuck", "carwalls", "carrec", "autopilot", "carmark", "donut", "wheelie", "twowheels", "cardance", "carhop", "corkscrew" } do S.on[id], act.tap[id] = nil, true end -- one click starts them, no switch first
local Car = { steps = {}, broken = {} }
act.car = Car

local function flat(v, other) local f = v * FLAT return f.Magnitude > 0.01 and f.Unit or other or Vector3.new(0, 0, -1) end
local function soft(dt, k) return 1 - math.exp(-dt * k) end
local function down(k) return UIS:IsKeyDown(Enum.KeyCode[k]) end
local function still() return UIS:GetFocusedTextBox() ~= nil or act.camera.flying() ~= nil end -- typing, or the free camera has the keys
local function keys() -- forward, right, up: from -1 to 1
	if still() then return 0, 0, 0 end
	local function one(a, b) return (down(a) or b and down(b)) and 1 or 0 end
	return one("W", "Up") - one("S", "Down"), one("D", "Right") - one("A", "Left"), one("E") - one("Q")
end

---------------------------------------------------------------- the car you drive
local car, seenAt = nil, 0
local ray, touch = RaycastParams.new(), OverlapParams.new()
ray.RespectCanCollide, touch.RespectCanCollide = true, true
local function mine(root) if not isnetworkowner then return true end local ok, r = pcall(isnetworkowner, root) return not ok or r end
local function find()
	local c = player.Character
	local h = c and c:FindFirstChildOfClass("Humanoid")
	local seat = h and h.Health > 0 and h.SeatPart
	if not seat or not seat:IsDescendantOf(workspace) then car = nil return end
	local root = seat.AssemblyRootPart or seat
	if not seat:IsA("VehicleSeat") and (root.Anchored or not mine(root)) then car = nil return end -- a passenger, or a bench
	if car and car.seat == seat and car.root == root and os.clock() - seenAt < 3 then return car end
	seenAt = os.clock()
	local model, up = nil, seat.Parent
	while up and up ~= workspace and up ~= game do -- the biggest model around the seat that is still the size of a vehicle
		if up:IsA("Model") then if up:GetExtentsSize().Magnitude < 160 then model = up else break end end
		up = up.Parent
	end
	local all, loose, known = {}, {}, { [root] = true }
	for _, p in (model or seat):GetDescendants() do
		if p:IsA("BasePart") then
			all[#all + 1] = p
			local top = p.AssemblyRootPart
			if top and not known[top] and not p.Anchored then known[top] = true loose[#loose + 1] = top end
		end
	end
	for _, p in c:GetDescendants() do if p:IsA("BasePart") then all[#all + 1] = p end end
	local cf, size = seat.CFrame, seat.Size
	if model then cf, size = model:GetBoundingBox() end
	car = { seat = seat, model = model, root = root, hum = h, all = all, loose = loose, offset = root.CFrame:ToObjectSpace(cf), size = size }
	ray.FilterDescendantsInstances = { model or seat, c, workspace.CurrentCamera }
	touch.FilterDescendantsInstances = ray.FilterDescendantsInstances
	return car
end
local function need() local c = find() if not c then say("Sit in the driver's seat first.") end return c end
local function ground(at, far) local hit = workspace:Raycast(at, Vector3.new(0, -far, 0), ray) return hit and at.Y - hit.Position.Y or nil end
-- Puts the whole car somewhere, wheels too, so nothing gets pulled along
local function put_(c, cf)
	local parts = { c.root, unpack(c.loose) }
	if c.model then c.model:PivotTo(cf * c.root.CFrame:ToObjectSpace(c.model:GetPivot())) else c.root.CFrame = cf end
	for _, p in parts do if p.Parent then p.AssemblyLinearVelocity, p.AssemblyAngularVelocity = Vector3.zero, Vector3.zero end end
end

-- Some games freeze a parked car. A short tap of gas wakes it up
local tapAt
local function letGo() if tapAt then tapAt = nil V:SendKeyEvent(false, Enum.KeyCode.W, false, game) end end
local function awake(c)
	if not c.root.Anchored then letGo() return true end
	if not tapAt then tapAt = os.clock() V:SendKeyEvent(true, Enum.KeyCode.W, false, game) end
	if os.clock() - tapAt > 1.5 then letGo() c.root.Anchored = false return true end
	return false
end

-- Two pushers that carry the car: one for where it goes, one for how it lies
local function rig(root)
	local a = make("Attachment", root)
	local go = make("LinearVelocity", root, { Attachment0 = a, RelativeTo = Enum.ActuatorRelativeTo.World, ForceLimitsEnabled = false, VectorVelocity = root.AssemblyLinearVelocity })
	local face = make("AlignOrientation", root, { Attachment0 = a, Mode = Enum.OrientationAlignmentMode.OneAttachment, RigidityEnabled = true, CFrame = CFrame.lookAt(Vector3.zero, flat(root.CFrame.LookVector)) })
	return { go = go, face = face, root = root, off = function() for _, o in { go, face, a } do o:Destroy() end end }
end
-- Brakes for what is ahead and slides along it, so the car never gets pushed into a wall
local function clear(c, v, dt)
	local brake, box = math.max(dt * 2, 1 / 30), Vector3.new(math.min(c.size.X * 0.85, 500), math.max(c.size.Y * 0.6, 1), math.min(c.size.Z * 0.9, 500))
	local at = c.root.CFrame * c.offset
	for _ = 1, 3 do
		if v.Magnitude < 1 then break end
		local far = v * brake * 1.5 + v.Unit * 1.5
		if far.Magnitude > 900 then far = far.Unit * 900 end
		local hit = workspace:Blockcast(at, box, far, ray)
		if not hit then break end
		local into_ = v:Dot(hit.Normal)
		local most = math.max(hit.Distance - 1, 0) * math.abs(into_) / v.Magnitude / brake
		if into_ >= -most then break end
		v -= hit.Normal * (into_ + most)
	end
	return v
end
-- Lets the car pass through things. Solid again exactly as it was
local ghost = {}
local function solid() for p in ghost do if p.Parent then p.CanCollide = true end end table.clear(ghost) end
local function thin(c, want)
	if not want then if next(ghost) then solid() end return end
	for _, p in c.all do if p.CanCollide then ghost[p] = true p.CanCollide = false end end
end
-- While the car flies, E, Q, Space and Shift belong to Zeko and not to the game
local SINK, sunk = { Enum.KeyCode.E, Enum.KeyCode.Q, Enum.KeyCode.Space, Enum.KeyCode.LeftShift }, false
local function sink(want)
	if want == sunk then return end
	sunk = want
	if want then CAS:BindActionAtPriority("ZekoCar", function() return Enum.ContextActionResult.Sink end, false, Enum.ContextActionPriority.High.Value + 1, unpack(SINK)) else pcall(CAS.UnbindAction, CAS, "ZekoCar") end
end

---------------------------------------------------------------- flying: Car fly and Roadster
local fl
local function drop()
	if not fl then return end
	local id = fl.id
	if fl.rig then fl.rig.off() end
	fl = nil
	letGo()
	sink(false)
	solid()
	act.stopped(id)
end
local function begin(id)
	local c = need()
	if not c then return false end
	if Car.stopRoute then Car.stopRoute() end
	if Car.stopShow then Car.stopShow() end
	if fl and fl.root == c.root then -- from one way of flying to the other, or a landing called off
		local old = fl.id
		fl.id, fl.land, fl.high = id, nil, nil
		if old ~= id then act.stopped(old) end
		return
	end
	drop()
	fl = { id = id, root = c.root, yaw = flat(c.root.CFrame.LookVector), rest = math.clamp(ground(c.root.Position, 40) or 3, 0.5, 9), f = 0, s = 0, u = 0, bank = 0, pitch = 0, fast = 1 }
end
local function finish(id) if fl and fl.id == id then if fl.rig then fl.land = os.clock() else drop() end end end -- it glides down: a fall from high up can cost you the car
for _, id in { "carfly", "roadster" } do act.run[id] = { start = function() return begin(id) end, stop = function() finish(id) end } end

-- One key for every trick: the way you steer picks it
act.run.cartrick = { once = function()
	if not fl and act.run.carhop then return act.run.carhop.once() end -- on the ground the car hops first
	if not fl or not fl.rig or fl.land then return say("Fly first, then do a trick.") end
	if fl.trick then return end
	local f, s = keys()
	if f == 0 and s == 0 then s = math.random() < 0.5 and 1 or -1 end
	fl.trick = { at = os.clock(), pitch = -f, roll = f == 0 and -s or 0, time = f ~= 0 and 1 or 0.9 }
end }

local function turnTo(from, to, share)
	local a = math.atan2(from:Cross(to).Y, math.clamp(from:Dot(to), -1, 1)) * share
	return flat(CFrame.Angles(0, a, 0) * from), a
end
local function flyStep(dt, c)
	if fl.root ~= c.root then return drop() end
	if not fl.rig then
		if not awake(c) then return end
		fl.rig, fl.vel = rig(c.root), c.root.AssemblyLinearVelocity
		sink(true)
	end
	if not fl.rig.go.Parent then return drop() end
	if c.root.Anchored then c.root.Anchored = false end -- the game parks a car that hangs still
	local id, hover = fl.id, fl.id == "roadster"
	local style, rate, easy = val(id, 4), val(id, 5), val(id, hover and 6 or 7)
	local lean, tilt, through = val(id, hover and 7 or 8), hover or val(id, 9) == "On", val(id, hover and 11 or 10) == "On"
	local f, s, u = keys()
	local k = soft(dt, 15 - easy)
	fl.f += (f - fl.f) * k
	fl.s += (s - fl.s) * k
	fl.u += (u - fl.u) * k
	local cam, turned, dir = workspace.CurrentCamera.CFrame, 0, nil
	local look, side = flat(cam.LookVector, fl.yaw), flat(cam.RightVector)
	if style == "Steer" and (UIS.MouseBehavior ~= Enum.MouseBehavior.Default or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) and (f ~= 0 or s ~= 0) then style = "Look" end -- the mouse is turning the view: the car follows it
	if style == "Steer" then
		turned = -fl.s * math.rad(rate) * dt
		local turn = CFrame.Angles(0, turned, 0)
		fl.yaw, fl.vel = flat(turn * fl.yaw), turn * fl.vel -- the speed turns with the car, so it carves instead of sliding
		dir = fl.yaw * fl.f
	else
		dir = look * fl.f + side * fl.s
		if dir.Magnitude > 1 then dir = dir.Unit end
		if style == "Look" then fl.yaw, turned = turnTo(fl.yaw, look, soft(dt, 7)) elseif dir.Magnitude > 0.15 then fl.yaw, turned = turnTo(fl.yaw, dir.Unit, soft(dt, 4)) end
	end
	local braking = active("carbrake")
	if braking then dir = Vector3.zero end
	fl.fast += (((down("LeftShift") and not still() or active("carnitro") or active("carboost")) and val(id, 3) * (hover and 0.01 or 1) or 1) - fl.fast) * soft(dt, 4)
	local speed, at = val(id, 2) * fl.fast, c.root.Position
	local h = ground(at, 2000)
	if hover or fl.land then local next_ = ground(at + fl.vel * FLAT * 0.35 + Vector3.yAxis * 2, 2000) if next_ and h then h = math.min(h, math.max(next_ - 2, 0)) end end -- also looks where it is going
	if fl.land then
		dir *= 0.4
		local v = fl.vel:Lerp(dir * speed, soft(dt, 3))
		fl.vel = Vector3.new(v.X, fl.vel.Y + ((h and -math.clamp((h - fl.rest) * 1.4, 4, 150) or 0) - fl.vel.Y) * soft(dt, 5), v.Z)
		if not fl.low or at.Y < fl.low - 0.15 then fl.low, fl.lowAt = at.Y, os.clock() end
		if h and (h <= fl.rest + 0.7 or h < fl.rest + 8 and os.clock() - fl.lowAt > 0.5) then -- down, or resting on a curb or a slope and not getting lower
			c.root.AssemblyLinearVelocity, c.root.AssemblyAngularVelocity = fl.vel * FLAT * 0.6, Vector3.zero
			return drop()
		end
		if not h and not fl.told then fl.told = true say("Nothing below to land on. Fly over ground first.") end
	elseif hover then
		local want, now = dir * speed, fl.vel * FLAT
		local step = (11 - easy) * 9 * (fl.fast > 1.1 and 2 or 1) * (braking and 2.5 or 1) * dt * math.max(1, speed / 200)
		now = (want - now).Magnitude <= step and want or now + (want - now).Unit * step
		local vy
		if val(id, 9) == "On" and h then
			fl.high = math.clamp((fl.high or math.max(val(id, 8), h - fl.rest)) + fl.u * math.max(speed * 0.3, 30) * dt, 0, 1800) -- starts at the height it has
			local bob = val(id, 10) == "On" and fl.high > 2 and math.sin(os.clock() * 2.2) * 0.7 or 0
			vy = math.clamp((fl.rest + fl.high + bob - h) * 2.4, -math.max(speed * 0.5, 70), math.max(speed * 0.5, 70))
		else
			vy = fl.u * speed * 0.6
			fl.high = h and math.max(h - fl.rest, 2)
		end
		fl.vel = Vector3.new(now.X, fl.vel.Y + (vy - fl.vel.Y) * soft(dt, 4), now.Z)
	else
		fl.vel = fl.vel:Lerp((dir + Vector3.yAxis * (braking and 0 or fl.u * val(id, 6) / 100)) * speed, soft(dt, braking and 8 or 7 - easy * 0.5))
	end
	thin(c, through)
	if not through then fl.vel = clear(c, fl.vel, dt) end
	fl.rig.go.VectorVelocity = fl.vel
	fl.bank += (math.clamp(turned / math.max(dt, 1 / 240) / 1.8, -1, 1) * math.rad(lean) - fl.bank) * soft(dt, 5)
	fl.pitch += ((tilt and math.clamp(fl.vel.Y / math.max(speed, 40), -1, 1) * math.rad(hover and 16 or 25) or 0) - fl.pitch) * soft(dt, 7)
	local roll, flip, spin = 0, 0, 0
	if fl.trick then
		local t = (os.clock() - fl.trick.at) / fl.trick.time
		if t >= 1 then fl.trick = nil else
			local round = (t < 0.5 and 2 * t * t or 1 - (2 - 2 * t) ^ 2 / 2) * math.pi * 2
			roll, flip, spin = round * fl.trick.roll, round * fl.trick.pitch, round * (fl.trick.spin or 0)
		end
	end
	fl.rig.face.CFrame = CFrame.lookAt(Vector3.zero, fl.yaw) * CFrame.Angles(0, spin, 0) * CFrame.Angles(fl.pitch + flip, 0, 0) * CFrame.Angles(0, 0, fl.bank + roll)
	for _, p in c.loose do if p.Parent then p.AssemblyAngularVelocity = Vector3.zero end end
	fl.above = h and math.max(h - fl.rest, 0)
end

---------------------------------------------------------------- driving on the ground
local cruise, push, pair, mixIn, overAt = nil, 0, nil, 0, nil
local UNIT = { mph = 0.28 * 2.23694, ["km/h"] = 0.28 * 3.6, studs = 1 }
local function speedWords(v) local u = val("cardash", 0) return math.round(v * UNIT[u]) .. " " .. u end
act.run.speedhold = { start = function()
	local c = need()
	if not c then return false end
	local v = c.root.AssemblyLinearVelocity:Dot(flat(c.seat.CFrame.LookVector))
	if v < 8 then say("Drive first. Cruise keeps the speed you have.") return false end
	cruise = v
	task.defer(function() if cruise then say("Cruise at " .. speedWords(cruise) .. ".") end end)
end, stop = function() cruise = nil end }

local function unstuck()
	local c = need()
	if not c then return end
	if c.root.Anchored then return say("The game parked your car. Drive first.") end
	if fl then return end
	if Car.stopShow then Car.stopShow() end
	local at = c.root.Position + Vector3.yAxis * 4
	local look = flat(c.root.CFrame.LookVector)
	-- Inside something solid? Then up to the first free place above it
	local probe = Instance.new("Part")
	probe.Anchored, probe.CanCollide, probe.CanTouch, probe.CanQuery, probe.Transparency, probe.Size = true, false, false, false, 1, Vector3.new(math.min(c.size.X, 12), 3, math.min(c.size.Z, 30))
	probe.Parent = workspace
	for up = 0, 120, 3 do
		local spot = at + Vector3.yAxis * up
		probe.CFrame = CFrame.lookAt(spot, spot + look)
		local hit = false
		for _, p in workspace:GetPartsInPart(probe, touch) do if p.Anchored then hit = true break end end
		if not hit then at = spot break end
	end
	probe:Destroy()
	put_(c, CFrame.lookAt(at, at + look))
end
act.run.unstuck = { once = unstuck }

local function drive(dt, c)
	local root = c.root
	if root.Anchored then cruise = cruise and act.stopped("speedhold") return end -- parked: leave it to the game
	local v, fwd, right = root.AssemblyLinearVelocity, flat(c.seat.CFrame.LookVector), flat(c.seat.CFrame.RightVector)
	local fast, along, lat = (v * FLAT).Magnitude, v:Dot(fwd), v:Dot(right)
	local gas, turn = keys()
	if gas == 0 and turn == 0 and c.seat:IsA("VehicleSeat") and not still() then gas, turn = c.seat.ThrottleFloat, c.seat.SteerFloat end -- a controller
	local h = ground(root.Position, 14)
	local onRoad = h ~= nil
	local braking, nitro, boost = active("carbrake"), active("carnitro"), active("carboost")
	local dv = Vector3.zero
	push = (boost or nitro) and not braking and onRoad and math.min(push + dt * 3, 1) or 0 -- it builds up instead of kicking in
	if push > 0 then
		local want = gas ~= 0 and gas or nitro and (along < -2 and -1 or 1) or 0
		local top, more = boost and val("carboost", 2) or math.max(math.abs(along) + 20, 60), boost and val("carboost", 3) or 60
		if nitro then local k = val("carnitro", 2) / 100 top, more = boost and top * k or math.max(top, 90 * k), more * k end
		if want > 0 and along < top then dv += fwd * math.min(more * push * dt * want * math.clamp((top - along) / 40, 0.05, 1), top - along)
		elseif want < 0 and along < 2 and along > -top * 0.5 then dv += fwd * math.max(more * push * dt * want, -top * 0.5 - along) end
	end
	if cruise then
		if braking or gas < -0.1 or down("Space") and not still() then act.stopped("speedhold") cruise = nil say("Cruise stopped.")
		elseif gas > 0.1 and along > cruise then cruise = along -- W takes it faster
		elseif along < cruise and onRoad then dv += fwd * math.min(80 * dt, (cruise - along) * soft(dt, 6)) end
	end
	if braking then dv -= v * FLAT * soft(dt, 3.5)
	elseif val("carbrake", 2) == "On" and gas * along < 0 and math.abs(along) > 1 then dv -= fwd * along * soft(dt, 3) end

	local spin = root.CFrame:VectorToObjectSpace(root.AssemblyAngularVelocity)
	local was = spin
	if onRoad then
		-- Only makes the turn the game already takes stronger, so it can never steer the wrong way
		local yaw = spin.Y
		local a, b = turn > 0, yaw > 0
		if math.abs(turn) <= 0.2 then pair = nil elseif pair and pair[1] ~= a and pair[2] == b then yaw = 0 elseif math.abs(yaw) > 0.15 then pair = { a, b } end -- let the car swing round first
		if isOn("carsharp") and math.abs(turn) > 0.2 and fast > 15 and math.abs(yaw) > 0.15 then
			local k = val("carsharp", 0) / 100
			mixIn = math.min(mixIn + dt * (11 - val("carsharp", 1)) * 0.6, 1)
			local most = (1.2 + k * 2.4) * math.clamp(140 / fast, 0.35, 1)
			local want = math.max(math.abs(yaw), math.min(math.max(math.abs(yaw) * (1 + k * 0.9), (1.2 + k * 2.4) * math.abs(turn)), most)) * (yaw > 0 and 1 or -1)
			spin = Vector3.new(spin.X, spin.Y + (want - spin.Y) * soft(dt, 24) * mixIn, spin.Z)
			dv -= right * lat * soft(dt, 3 + 6 * k)
		else mixIn = 0 end
		if isOn("carcorner") and math.abs(turn) > 0.6 and along > val("carcorner", 0) then dv -= fwd * (along - val("carcorner", 0)) * soft(dt, 2) end
		if isOn("cargrip") then
			if val("cargrip", 0) == "On" and fast > 25 and math.abs(lat) > 1 then dv -= right * lat * soft(dt, 20) end
			if val("cargrip", 1) == "On" and math.abs(turn) < 0.1 and fast > 20 then spin *= Vector3.new(1, math.exp(-dt * 5), 1) end
		end
	end
	if isOn("cargrip") and val("cargrip", 2) == "On" and root.CFrame.UpVector.Y > 0.2 then local k = math.exp(-dt * 6) spin *= Vector3.new(k, 1, k) end
	if dv.Magnitude > 0 then root.AssemblyLinearVelocity = v + dv end
	if spin ~= was then root.AssemblyAngularVelocity = root.CFrame:VectorToWorldSpace(spin) end

	if val("unstuck", 1) == "By itself" and root.CFrame.UpVector.Y < 0.2 and v.Magnitude < 12 then
		overAt = overAt or os.clock()
		if os.clock() - overAt > 1 then overAt = nil unstuck() end
	else overAt = nil end
end

---------------------------------------------------------------- staying in the seat
local locked
local function lock(h)
	if locked == h then return end
	if locked then pcall(locked.SetStateEnabled, locked, Enum.HumanoidStateType.Jumping, true) locked = nil end
	if h and h:GetStateEnabled(Enum.HumanoidStateType.Jumping) then h:SetStateEnabled(Enum.HumanoidStateType.Jumping, false) locked = h end
end

---------------------------------------------------------------- every physics step
Car.find, Car.need, Car.rig, Car.clear, Car.thin, Car.awake, Car.letGo, Car.put, Car.ground, Car.flat, Car.soft, Car.keys, Car.drop = find, need, rig, clear, thin, awake, letGo, put_, ground, flat, soft, keys, drop
Car.ray = ray
Car.flying, Car.cruise, Car.words = function() return fl end, function() return cruise end, nil
local idle = true
local function step(name, f, ...)
	if Car.broken[name] then return end
	local ok, err = pcall(f, ...)
	if ok then return err end
	Car.broken[name] = err
	warn("Zeko car, " .. name .. ": " .. tostring(err))
	say("A car function doesn't work in this game.")
	drop()
	if Car.stopShow then Car.stopShow() end
end
on(Run.PreSimulation, function(dt)
	local jump = act.armed.carbrake and val("carbrake", 0) == "Space" -- Space brakes: while you move it must not throw you out of the seat
	local any = jump or fl ~= nil or Car.showing and Car.showing() ~= nil or val("unstuck", 1) == "By itself" or val("carbrake", 2) == "On"
	if not any then for _, id in ALL do if isOn(id) or active(id) then any = true break end end end
	if not any and idle then return end
	idle = not any
	local c = any and find() or nil
	if not c then
		drop()
		letGo()
		solid()
		lock(nil)
		if cruise then cruise = nil act.stopped("speedhold") end
	end
	local busy = false
	for name, f in Car.steps do if step(name, f, dt, c) then busy = true end end
	lock(c and (fl or busy or isOn("seatlock") or jump and (active("carbrake") or (c.root.AssemblyLinearVelocity * FLAT).Magnitude > 8)) and c.hum or nil)
	if not c then return end
	if fl then step("fly", flyStep, dt, c) elseif not busy then step("drive", drive, dt, c) end
end)

---------------------------------------------------------------- speed display
do
	local f, follow = act.float("cardash", 0.5, 0.9)
	surface(f, 0.72, "row")
	local inside = make("Frame", f, { AutomaticSize = AUTO.X, ZIndex = 2 })
	bind(function() inside.Size = px(0, math.round(46 * L.ts)) end)
	list(inside, 12, true)
	make("UIPadding", inside, { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) })
	local function cell(i, size, weight, colour, wide, words)
		local l = text(inside, size, weight, colour, { Size = dim(0, 0, 1, 0), AutomaticSize = wide and AUTO.None or AUTO.X, LayoutOrder = i, Text = words or "", TextXAlignment = wide and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left })
		if wide then bind(function() l.Size = dim(0, wide * L.ts, 1, 0) end) end
		return l
	end
	local gear, speed, unit, high, doing = cell(1, 15, "semi", "dim", 12), cell(2, 26, "bold", "ink", 58), cell(3, 13, "normal", "dim"), cell(4, 15, "semi", "ink"), cell(5, 14, "semi", "acc")
	local shownAt = 0
	act.camera.parts.cardash = function()
		if not isOn("cardash") then return end
		local c = car
		f.Visible = not isShut or c ~= nil
		follow()
		if not f.Visible or os.clock() - shownAt < 0.05 then return end
		shownAt = os.clock()
		local v = c and c.root.AssemblyLinearVelocity or Vector3.zero
		local along = c and v:Dot(flat(c.seat.CFrame.LookVector)) or 0
		speed.Text, unit.Text = tostring(math.round((fl and v or v * FLAT).Magnitude * UNIT[val("cardash", 0)])), val("cardash", 0)
		gear.Text = not c and "P" or fl and "F" or c.root.Anchored and "P" or along < -2 and "R" or math.abs(along) < 1 and "N" or "D"
		high.Text = fl and fl.above and math.round(fl.above * 0.28) .. " m up" or ""
		high.Visible = high.Text ~= ""
		local now = Car.words and Car.words() or fl and (fl.land and "Landing" or fl.fast > 1.05 and "Fast") or active("carnitro") and "Nitro" or active("carboost") and "Boost" or cruise and "Cruise" or ""
		doing.Text, doing.Visible = now, now ~= ""
	end
	table.insert(act.camera.order, "cardash")
end
act.off[#act.off + 1] = function() drop() letGo() solid() lock(nil) sink(false) end

end) into = binds if not ok then warn("Zeko page vehicle.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Vehicle page: record a route, then the car drives it again. One file for each game in Zeko/routes
local Car, player = act.car, game:GetService("Players").LocalPlayer
local FLAT, flat, soft = Vector3.new(1, 0, 1), Car.flat, Car.soft
local FILE = ROOT .. "routes/" .. tostring(game.GameId) .. ".json"
pcall(makefolder, ROOT .. "routes")
local R = { pick = false, list = {} } -- list: { name, p = { { x, y, z, speed, lookX, lookZ } }, m = { numbers of the marked points } }
do
	local ok, saved = pcall(function() return Http:JSONDecode(readfile(FILE)) end)
	if ok and type(saved) == "table" and type(saved.list) == "table" then
		for _, r in saved.list do if type(r) == "table" and type(r.name) == "string" and type(r.p) == "table" and #r.p > 4 then r.m = type(r.m) == "table" and r.m or {} table.insert(R.list, r) end end
		R.pick = saved.pick
	end
end
local function keepFile() return pcall(function() writefile(FILE, Http:JSONEncode(R)) end) end
local function named(n) for i, r in R.list do if r.name == n then return r, i end end end
local function picked() return named(R.pick) or R.list[1] end

---------------------------------------------------------------- recording
local rec
act.run.carrec = { start = function()
	if not Car.need() then return false end
	if Car.stopRoute then Car.stopRoute() end
	rec = { p = {}, m = {}, at = 0 }
end, stop = function()
	local r = rec
	rec = nil
	if not r then return end
	if #r.p < 5 then return task.defer(say, "Too short, not saved.") end
	local n = 1
	while named("Route " .. n) do n += 1 end
	r.name, r.at, R.pick = "Route " .. n, nil, "Route " .. n
	table.insert(R.list, r)
	local ok = keepFile()
	task.defer(function() say(ok and r.name .. " is saved." or "The route could not be saved.") if S.page == "vehicle" then redraw() end end)
end }
act.run.carmark = { once = function()
	if not rec or #rec.p == 0 then return say("Record a route first.") end
	if rec.m[#rec.m] ~= #rec.p then table.insert(rec.m, #rec.p) end
	say("Stop " .. #rec.m .. " marked.")
end }
local function tenth(x) return math.round(x * 10) / 10 end
local function record(c)
	if os.clock() - rec.at < 0.1 then return end
	rec.at = os.clock()
	local p, v, look, last = c.root.Position, c.root.AssemblyLinearVelocity, c.root.CFrame.LookVector, rec.p[#rec.p]
	if last and (p - Vector3.new(last[1], last[2], last[3])).Magnitude < 0.8 then return end -- standing still adds nothing
	if #rec.p < 9000 then table.insert(rec.p, { tenth(p.X), tenth(p.Y), tenth(p.Z), tenth(v.Magnitude), math.round(look.X * 100) / 100, math.round(look.Z * 100) / 100 }) end
end

---------------------------------------------------------------- the route as one smooth line
local function smooth(r)
	local pos, far = {}, { 0 }
	for i, q in r.p do pos[i] = Vector3.new(q[1], q[2], q[3]) if i > 1 then far[i] = far[i - 1] + (pos[i] - pos[i - 1]).Magnitude end end
	return { r = r, pos = pos, far = far, long = far[#far] }
end
local function between(w, s) -- the point before this distance, and how far on from it
	local lo, hi = 1, #w.far
	while hi - lo > 1 do local m = (lo + hi) // 2 if w.far[m] <= s then lo = m else hi = m end end
	return lo, math.clamp((s - w.far[lo]) / math.max(w.far[lo + 1] - w.far[lo], 1e-3), 0, 1)
end
local function at(w, s)
	local i, t = between(w, math.clamp(s, 0, w.long))
	local a, b = w.pos[i], w.pos[i + 1]
	local before, after = w.pos[i - 1] or a, w.pos[i + 2] or b
	return 0.5 * (2 * a + (b - before) * t + (2 * before - 5 * a + 4 * b - after) * t * t + (3 * a - before - 3 * b + after) * t * t * t), i, t
end
local function nearest(w, p) local best, d = 1, math.huge for i, q in w.pos do local x = (q - p).Magnitude if x < d then best, d = i, x end end return best, d end

local lineFolder, lineOf
local function line(r)
	if lineFolder and lineOf == r then return end
	if lineFolder then lineFolder:Destroy() lineFolder = nil end
	lineOf = r
	if not r then return end
	lineFolder = Instance.new("Folder")
	local w = smooth(r)
	local step = math.max(w.long / 250, 6)
	for s = step, w.long, step do
		local a, b = at(w, s - step) - Vector3.yAxis * 1.5, at(w, s) - Vector3.yAxis * 1.5
		if (b - a).Magnitude > 0.2 then make("Part", lineFolder, { Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false, Material = Enum.Material.Neon, Color = L.acc, Transparency = 0.35, Size = Vector3.new(0.35, 0.15, (b - a).Magnitude), CFrame = CFrame.lookAt((a + b) / 2, b) }) end
	end
	lineFolder.Parent = workspace
end

---------------------------------------------------------------- driving it
local ap
local function quit(words, stand)
	if not ap then return end
	local a = ap
	ap = nil
	if a.rig then
		a.rig.off()
		if a.root.Parent and not a.root.Anchored then local v = a.root.AssemblyLinearVelocity a.root.AssemblyLinearVelocity, a.root.AssemblyAngularVelocity = Vector3.new(v.X, 0, v.Z) * (stand and 0 or 0.3) + Vector3.new(0, math.min(v.Y, 0), 0), Vector3.zero end
	end
	Car.letGo()
	Car.thin(nil, false)
	act.stopped("autopilot")
	if words then task.defer(say, words) end
end
Car.stopRoute = function() if rec then act.stopped("carrec") act.run.carrec.stop() end quit() end
local function aim(a, p) -- where to join the line from here
	local i, d = nearest(a.w, p)
	local back = a.dir < 0
	local left = back and a.w.far[i] or a.w.long - a.w.far[i]
	if d < 25 and left > 15 then a.s = a.w.far[i] else a.s = back and a.w.long or 0 end
	a.join = (at(a.w, a.s) - p).Magnitude > 6
	a.marks = {}
	for _, m in a.w.r.m do a.marks[m] = true end
	a.stopped = nil
end
act.run.autopilot = { start = function()
	local r = picked()
	if not r then say("Record a route first.") return false end
	local c = Car.need()
	if not c then return false end
	if rec then act.stopped("carrec") act.run.carrec.stop() end
	Car.drop()
	if Car.stopShow then Car.stopShow() end
	ap = { w = smooth(r), dir = val("autopilot", 8) == "Backward" and -1 or 1, loops = 0, began = os.clock(), root = c.root, speed = 0, free = false }
	aim(ap, c.root.Position)
end, stop = function() quit() end }

local function pressE(p)
	local best, d = nil, val("carmark", 3)
	for _, o in workspace:GetDescendants() do
		if o:IsA("ProximityPrompt") and o.Enabled then
			local on_ = o.Parent
			local q = on_ and (on_:IsA("BasePart") and on_.Position or on_:IsA("Attachment") and on_.WorldPosition or on_:IsA("Model") and on_:GetPivot().Position)
			if q and (q - p).Magnitude < d then best, d = o, (q - p).Magnitude end
		end
	end
	if best and fireproximityprompt then pcall(fireproximityprompt, best) end
end
local function arrived(c)
	ap.loops += 1
	local how, most = val("autopilot", 6), val("autopilot", 10)
	if how == "Stop" or most > 0 and ap.loops >= most then return quit("Route finished.", true) end
	ap.pause = val("autopilot", 9) > 0 and os.clock() + val("autopilot", 9) or nil
	if how == "Back and forth" then ap.dir = -ap.dir end
	ap.s = ap.dir > 0 and 0 or ap.w.long
	for _, m in ap.w.r.m do ap.marks[m] = true end
	if how == "Loop" then
		local first = at(ap.w, ap.s)
		if val("autopilot", 7) == "Teleport" then
			ap.speed = 0
			Car.put(c, CFrame.lookAt(first, first + flat(at(ap.w, ap.s + ap.dir * 4) - first)))
		else ap.join = (first - c.root.Position).Magnitude > 12 end
	end
end
function Car.steps.autopilot(dt, c)
	line(c and val("autopilot", 15) == "On" and picked() or nil)
	if rec then if c then record(c) else act.stopped("carrec") act.run.carrec.stop() end end
	if not ap then return end
	if not c then if ap.rig then ap.rig.off() ap.rig = nil end ap.lost = true return end -- out of the car: it carries on when you are back
	if ap.lost or ap.root ~= c.root then if ap.rig then ap.rig.off() ap.rig = nil end ap.lost, ap.root = false, c.root aim(ap, c.root.Position) end
	local minutes = val("autopilot", 11)
	if minutes > 0 and os.clock() - ap.began > minutes * 60 then return quit("Time is up.", true) end
	if not ap.rig then
		if ap.hands == nil and not Car.awake(c) then return true end
	end
	-- Your hands on the keys always win
	local hands = val("autopilot", 12)
	local f, s = Car.keys()
	local driving = f ~= 0 or s ~= 0 or act.active("carbrake")
	if not driving then ap.free = true end -- keys you still held at the start don't count
	if hands ~= "Ignore" and ap.free and driving then
		if hands == "Stop" then return quit("You took over.") end
		if not ap.hands then say("Paused. Let go to carry on.") end
		ap.hands = os.clock()
		if ap.rig then ap.rig.off() ap.rig = nil Car.thin(c, false) end
	end
	if ap.hands then
		if os.clock() - ap.hands < val("autopilot", 13) then return false end
		ap.hands = nil
		aim(ap, c.root.Position)
		return true
	end
	if not ap.rig then ap.rig, ap.vel, ap.yaw = Car.rig(c.root), c.root.AssemblyLinearVelocity, flat(c.root.CFrame.LookVector) ap.speed = ap.vel.Magnitude end
	if not ap.rig.go.Parent then return quit("The game stopped the autopilot.") end
	if c.root.Anchored then c.root.Anchored = false end
	local through = val("autopilot", 14) == "On"
	Car.thin(c, through)
	local p, want, tangent = c.root.Position, nil, nil
	if ap.pause then
		want, ap.speed = Vector3.zero, 0
		if os.clock() > ap.pause then ap.pause = nil end
	elseif ap.join then
		local to = at(ap.w, ap.s) - p
		local top = math.max(val("autopilot", 4), 60)
		if val("autopilot", 5) > 0 then top = math.min(top, val("autopilot", 5)) end
		ap.speed = math.min(ap.speed + 90 * dt, top, 12 + to.Magnitude * 2)
		if to.Magnitude < 5 then ap.join = false end
		want = to.Magnitude > 0.1 and to.Unit * ap.speed or Vector3.zero
		tangent = want
	else
		local here, i, t = at(ap.w, ap.s)
		local a, b = ap.w.r.p[i], ap.w.r.p[i + 1]
		local top = val("autopilot", 2) == "Fixed" and val("autopilot", 4) or math.max((a[4] + (b[4] - a[4]) * t) * val("autopilot", 3), 12)
		if val("autopilot", 5) > 0 then top = math.min(top, val("autopilot", 5)) end
		local off = (here - p).Magnitude
		top *= math.clamp(1.6 - off / 25, 0.15, 1) -- waits for a car that fell behind
		ap.speed += math.clamp(top - ap.speed, -160 * dt, 110 * dt)
		local before = ap.s
		ap.s = ap.s + ap.dir * ap.speed * dt
		for m in ap.marks do
			local x = ap.w.far[m]
			if x and (x - before) * ap.dir >= 0 and (ap.s - x) * ap.dir >= 0 then
				ap.marks[m] = nil
				if val("carmark", 1) > 0 then ap.pause = os.clock() + val("carmark", 1) end
				if val("carmark", 2) == "On" then task.spawn(pressE, p) end
			end
		end
		if ap.s > ap.w.long or ap.s < 0 then arrived(c) return true end
		local ahead = at(ap.w, math.clamp(ap.s + ap.dir * math.max(ap.speed * 0.12, 2), 0, ap.w.long))
		tangent = ahead - at(ap.w, ap.s)
		tangent = tangent.Magnitude > 0.05 and tangent.Unit * ap.speed or Vector3.zero
		want = tangent + (at(ap.w, ap.s) - p) * 5
	end
	ap.vel = ap.vel:Lerp(want, soft(dt, 14))
	if not through then ap.vel = Car.clear(c, ap.vel, dt) end
	ap.rig.go.VectorVelocity = ap.vel
	if tangent and (tangent * FLAT).Magnitude > 2 then
		local to = flat(tangent)
		if ap.dir < 0 and val("autopilot", 8) ~= "Backward" and not ap.join then local q = ap.w.r.p[between(ap.w, ap.s)] to = flat(Vector3.new(q[5], 0, q[6]), to) end -- on the way back the nose stays as it was recorded
		ap.yaw = flat(ap.yaw:Lerp(to, soft(dt, 9)), to)
		ap.pitch = (ap.pitch or 0) + (math.clamp(math.atan2(tangent.Y, (tangent * FLAT).Magnitude), -0.6, 0.6) * (ap.yaw:Dot(flat(tangent)) < 0 and -1 or 1) - (ap.pitch or 0)) * soft(dt, 8)
	end
	ap.rig.face.CFrame = CFrame.lookAt(Vector3.zero, ap.yaw) * CFrame.Angles(ap.pitch or 0, 0, 0)
	return true
end
function Car.words()
	if rec then return "Recording" end
	if ap then return ap.hands and "Paused" or math.floor(math.clamp(ap.dir > 0 and ap.s / ap.w.long or 1 - ap.s / ap.w.long, 0, 1) * 100) .. "% of the route" end
end
Car.route = function() return ap, rec, R end

---------------------------------------------------------------- the routes in the menu
local sure
function special.routes(parent)
	local now = picked()
	if not now then
		text(parent, 14, "normal", "ink", { Text = "No routes in this game yet. Switch on Record a route.", TextWrapped = true, Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
		return
	end
	local box = make("Frame", parent, { Size = dim(1, 0, 0, 38), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	list(box, 5, true, { Wraps = true })
	for i, r in R.list do
		chip(box, r.name, { mode = function() return picked() == r and "acc" or "soft" end, order = i }, function() R.pick, sure = r.name, nil quit() keepFile() redraw() end)
	end
	local row_ = make("Frame", parent, { Size = dim(1, 0, 0, 44), LayoutOrder = nextOrder() })
	local box_, name = field(row_, 0.66, "New name", { Size = dim(1, -200, 1, 0) })
	local both = make("Frame", row_, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = dim(0, 0, 1, 0), AutomaticSize = AUTO.X })
	list(both, 6, true)
	local function fit() box_.Size = dim(1, -both.AbsoluteSize.X - 8, 1, 0) end
	both:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	local function rename()
		local n = name.Text:gsub("^%s+", ""):gsub("%s+$", ""):sub(1, 24)
		if n == "" then return end
		if named(n) then return say("That name is taken.") end
		now.name, R.pick = n, n
		keepFile()
		redraw()
	end
	chip(both, "Rename", { h = 44, order = 1 }, rename)
	task.defer(fit)
	name.FocusLost:Connect(function(enter) if enter then rename() end end)
	chip(both, sure == now and "Sure?" or "Delete", { h = 44, order = 2 }, function()
		if sure ~= now then sure = now return redraw() end
		sure = nil
		quit()
		local _, i = named(now.name)
		table.remove(R.list, i)
		R.pick = R.list[1] and R.list[1].name or false
		keepFile()
		redraw()
	end)
end
act.off[#act.off + 1] = function()
	if rec then act.run.carrec.stop() end
	quit()
	line(nil)
end

end) into = binds if not ok then warn("Zeko page vehicle2-autopilot.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Vehicle page: drive through walls. The car itself stays solid, or it would fall through the road.
-- Only the walls in its way let it through, only for you, and they are solid again once you are out
local Car, active = act.car, act.active
local Players = game:GetService("Players")
local off, seen, pad, floorY, held, passed, sits = {}, {}, nil, nil, false, 0, 0 -- held: nothing real below, so the unseen floor carries the car. passed: when it last went through a wall. sits: how the car normally sits on the road
local ray, box = RaycastParams.new(), OverlapParams.new()
local UP = Vector3.yAxis
local function hidePad() if pad then pad:Destroy() pad = nil end end
local function back(p) if p.Parent then p.CanCollide = true end off[p], seen[p] = nil, nil end
local function tall(p) local c, z = p.CFrame, p.Size return math.abs(c.RightVector.Y) * z.X + math.abs(c.UpVector.Y) * z.Y + math.abs(c.LookVector.Y) * z.Z end
local function topOf(p) return p.Position.Y + tall(p) / 2 end
-- Something whose thinnest side points up is a road, a floor or a ramp: you drive on it, however long or steep it is
local function isRoad(p)
	local c, z = p.CFrame, p.Size
	local axis, thinnest = c.RightVector, z.X
	if z.Y < thinnest then axis, thinnest = c.UpVector, z.Y end
	if z.Z < thinnest then axis, thinnest = c.LookVector, z.Z end
	return thinnest < 6 and math.abs(axis.Y) > 0.6 and math.max(z.X, z.Y, z.Z) > thinnest * 2
end
local function inside(cf, size) local near = {} for _, p in workspace:GetPartBoundsInBox(cf, size, box) do near[p] = true end return near end
local function settle(near) -- solid again 0.6 seconds after you left it
	local now = os.clock()
	for p in off do if not p.Parent then off[p], seen[p] = nil, nil elseif near[p] then seen[p] = now elseif now - (seen[p] or 0) > 0.6 then back(p) end end
end
function Car.steps.walls(_, c)
	local want = active("carwalls") and c and not Car.flying()
	if not want and not next(off) and not ((held or os.clock() - passed < 10) and c and not Car.flying()) then held, passed = false, 0 return hidePad() end
	local char = Players.LocalPlayer.Character
	local skip = { workspace.CurrentCamera, c and c.model or nil }
	for _, q in Players:GetPlayers() do if q.Character then skip[#skip + 1] = q.Character end end
	if pad then skip[#skip + 1] = pad end -- a solid part is always found by rays, whatever CanQuery says
	box.FilterDescendantsInstances = skip
	if not c then
		held, passed = false, 0
		hidePad()
		if not char then return settle({}) end
		local cf, size = char:GetBoundingBox()
		return settle(inside(cf, size + UP * 2))
	end
	local cf, size, v = c.root.CFrame * c.offset, c.size, c.root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
	local speed = v.Magnitude
	local dir = speed > 1 and v.Unit or Car.flat(cf.LookVector)
	local right, ahead, bottom = dir:Cross(UP), math.clamp(speed * 0.4, 8, 160), cf.Position.Y - size.Y / 2
	local half, side = math.max(size.X, size.Z) / 2, math.min(size.X, size.Z) * 0.45
	-- The first ground straight below, looking past roofs and things that aren't solid
	local function below(from, far, highest)
		local list_ = table.clone(skip)
		for _ = 1, 6 do
			ray.FilterDescendantsInstances = list_
			local hit = workspace:Raycast(from, Vector3.new(0, -far, 0), ray)
			if not hit then return end
			local p = hit.Instance
			if (p:IsA("Terrain") or p.CanCollide or off[p]) and hit.Normal.Y > 0.55 and hit.Position.Y <= highest then return hit end
			list_[#list_ + 1] = p
		end
	end
	local function floorAt(q, more) return below(Vector3.new(q.X, bottom + 12, q.Z), 80, bottom + more) end
	local floor, road = {}, {}
	for _, d in { -half, 0, half * 0.5 } do for _, s in { -1, 0, 1 } do
		local hit = floorAt(cf.Position + dir * d + right * s * side, 3.5)
		if hit then floor[hit.Instance] = true end
	end end
	-- The road ahead, step by step from the wheels: hills and bridges are never a wall
	local long = math.max(3, (half + ahead) / 12)
	local rise = long * 0.6 + 0.8
	for _, s in { -1, 0, 1 } do
		local h, d = bottom, 0
		while d < half + ahead do
			d += long
			local q = cf.Position + right * s * side + dir * d
			local hit = below(Vector3.new(q.X, h + rise, q.Z), rise + 6, math.huge)
			if not hit then break end
			floor[hit.Instance] = true
			if d > half then road[hit.Instance] = true end
			h = hit.Position.Y
		end
	end
	local body
	for p in floor do
		if off[p] then
			local under_ = topOf(p) <= bottom + 0.25
			if not under_ and road[p] then body = body or inside(cf, size + Vector3.one) under_ = not body[p] end
			if under_ then back(p) end
		end
	end
	if want then
		local walls = {}
		local function look(from, way)
			local list_ = table.clone(skip)
			for _ = 1, 5 do
				ray.FilterDescendantsInstances = list_
				local hit = workspace:Raycast(from, way, ray)
				if not hit then return end
				local p = hit.Instance
				if p.CanCollide and not p:IsA("Terrain") and math.abs(hit.Normal.Y) < 0.55 then walls[p] = true end
				list_[#list_ + 1] = p
			end
		end
		for _, y in { bottom + 3, size.Y > 4 and bottom + size.Y * 0.75 or nil } do
			local mid = Vector3.new(cf.Position.X, y, cf.Position.Z)
			for _, s in { -1, 0, 1 } do look(mid + right * s * (side + 0.5) - dir * half * 0.5, dir * (half * 1.5 + ahead)) end
			for _, way in { right, -right, (dir + right).Unit, (dir - right).Unit } do look(mid, way * (half + 3)) end
		end
		for p in walls do
			local top = topOf(p)
			if not floor[p] and not off[p] and top > bottom + 2.5 and not (tall(p) < 3 and top < bottom + 4) and not isRoad(p) then off[p], seen[p] = true, os.clock() p.CanCollide = false end
		end
	end
	settle(inside(CFrame.lookAt(cf.Position + dir * ahead / 2, cf.Position + dir * (ahead / 2 + 1)), Vector3.new(half * 2 + 8, size.Y + 10, half * 2 + ahead + 8)))
	-- Some buildings have no ground of their own. Inside those an unseen floor holds the car at the height of the road
	local touching = false
	if next(off) then for p in inside(cf, size + Vector3.one * 3) do if off[p] then touching, passed = true, os.clock() break end end end
	if want and passed > 0 then passed = os.clock() end
	local missing = false -- the world ends under the car or just ahead: the floor has to be there before the wheels are
	if passed > 0 then for _, d in { -half, 0, half + 4, half + speed * 0.4 } do
		local q = cf.Position + dir * d
		if not below(Vector3.new(q.X, bottom + 12, q.Z), 512, bottom + 8) then missing = true break end
	end end
	local under_ = floorAt(cf.Position, 6)
	if under_ and bottom - under_.Position.Y < 2.5 then
		floorY = under_.Position.Y
		if not pad then sits = math.clamp(bottom - floorY, -2, 0) end
		if not missing then held = false return hidePad() end
	end
	-- It stays until there is real ground again, also after you switch this off
	held = held or touching or missing
	if not missing and below(cf.Position, 60, bottom) or not floorY or bottom < floorY - 30 or Car.flying() then held = false end
	if not held then return hidePad() end
	if bottom < floorY + sits - 0.8 then
		local now = c.root.AssemblyLinearVelocity
		c.root.AssemblyLinearVelocity = Vector3.new(now.X, math.max(now.Y, math.min(12, (floorY + sits - bottom) * 5)), now.Z)
	end
	if not pad then pad = make("Part", workspace, { Name = "ZekoFloor", Anchored = true, CanCollide = true, CanTouch = false, Transparency = 1, Size = Vector3.new(500, 1, 500) }) end
	-- It lies still and only jumps on by whole steps: a floor that moves under the wheels pushes the car around
	local spot = Vector3.new(math.round(cf.Position.X / 100) * 100, floorY - 0.5, math.round(cf.Position.Z / 100) * 100)
	if pad.Position ~= spot then pad.Position = spot end
end
Car.walls = function() return off, pad end
act.off[#act.off + 1] = function() for p in off do back(p) end hidePad() end

end) into = binds if not ok then warn("Zeko page vehicle3-walls.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Car buttons: the bar on the screen (Start flying, then the rest) and the tiles of the Vehicle page.
-- Every button is made once and only moves, shows and hides. Places are kept in S.at.dock
local Car, active, tap = act.car, act.active, act.tap
local FN, IDS = {}, {}
for _, f in D.features do if f.group then FN[f.id] = f if f.id ~= "cardock" and f.id ~= "cardash" then IDS[#IDS + 1] = f.id end end end
-- The Show button: the show moves come out of it like a fan
local MOVES, fan = {}, false
for _, f in D.features do if f.group == "Show" then MOVES[#MOVES + 1] = f.id end end
FN.carshow = { id = "carshow", name = "Show", short = "Show", o = {} }
IDS[#IDS + 1] = "carshow"
local HOLDS = { carnitro = true, carbrake = true }

local function lit(id) if id == "carshow" then return fan end if Car.moving and Car.moving() == id then return true end if tap[id] then return active(id) end return isOn(id) end
-- One click: starts it, stops it, or does it once
local function click(id)
	if id == "carshow" then fan = not fan and os.clock() return runBinds() end
	if not tap[id] then
		S.on[id] = not isOn(id)
		save()
		apply()
	elseif act.run[id] and act.run[id].once then if Car.need() then act.run[id].once() end
	elseif active(id) then act.halt(id)
	elseif Car.need() then act.begin(id) end
end
Car.click = click

---------------------------------------------------------------- the bar
local dock = type(S.at.dock) == "table" and S.at.dock or {}
S.at.dock = dock
do
	local seen, list_ = {}, {}
	for _, id in type(dock.list) == "table" and dock.list or { "carfly", "carboost", "carnitro", "carbrake", "cartrick", "carwalls", "unstuck", "carshow" } do
		if table.find(IDS, id) and not seen[id] then seen[id] = true list_[#list_ + 1] = id end
	end
	if #list_ == 0 then list_[1] = "carfly" end
	if not dock.show and not seen.carshow and #list_ < 12 then list_[#list_ + 1] = "carshow" end
	dock.list, dock.show = list_, true
	if type(dock.free) ~= "table" then dock.free = {} end
	if type(dock.size) ~= "table" then dock.size = {} end
	if type(dock.x) ~= "number" or type(dock.y) ~= "number" then dock.x, dock.y = 0.5, 0.11 end
end
local R, UNDER, GAP, MAIN, SMALL, WIDE, MOST = 58, 19, 9, 46, 36, 560, 12 -- round buttons with their name under them
local inCar, seated, open, unlocked, since, pick, drag, held = false, false, false, false, 0, nil, nil, nil
local layer = make("Frame", gui, { ZIndex = 0 })
local zoom = make("UIScale", layer)
local items = {}

-- Glow behind a part, and an edge light that walks around it. Both follow the menu's own glow
local function aura(b, k, mode)
	local back = make("Frame", b, { Size = UDim2.fromScale(1, 1), ZIndex = -1 })
	corner(back, k)
	local halo = make("UIShadow", back, { Offset = px(0, 0), BlurRadius = UDim.new(0, 30), Transparency = 1 })
	local line = make("UIStroke", back, { Name = "Aim", Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
	local turn = make("UIGradient", line, { Transparency = alphas(0, 0, 0.35, 0, 0.5, 1, 0.65, 0, 1, 0) })
	bind(function()
		back.BackgroundColor3, back.BackgroundTransparency = mix(L.acc, L.bg, 0.38), mode() == "acc" and L.glass and 0.08 or 1
		halo.Color, line.Color = L.acc, L.acc
	end)
	local on_ = 0
	return function(dt, want, t)
		on_ += (want - on_) * (1 - math.exp(-dt * 8))
		local glow = math.min(1, L.glow * 4.5) * on_
		halo.Enabled, line.Enabled = glow > 0.01, glow > 0.01
		if glow <= 0.01 then return end
		halo.Transparency = 1 - glow * (0.62 + 0.26 * math.sin(t * 3))
		line.Transparency = 1 - math.min(1, glow * 1.2)
		turn.Rotation = t * 150 % 360
	end
end
-- A part of the bar. x, y are its middle; it swings to its place like on a spring
local function item(name, w, h, k, mode)
	local b = make("TextButton", layer, { AnchorPoint = Vector2.new(0.5, 0.5), Size = px(w, h), Visible = false })
	surface(b, k, mode)
	local it = { name = name, b = b, w = w, h = h, x = 0, y = 0, s = 0, vx = 0, vy = 0, vs = 0, tx = 0, ty = 0, want = 0, size = 1, scale = make("UIScale", b), glow = aura(b, k, mode), flash = 0, over = false }
	local ring = make("Frame", b, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 5 })
	corner(ring, k)
	local edge = make("UIStroke", ring, { Name = "Aim", Thickness = 2 })
	bind(function() edge.Color = L.acc end)
	function it.pop() -- the ring that runs out of a click
		it.vs += 5
		move(ring, 0.42, SOFT, function(p)
			if not ring.Parent then return end
			ring.Visible, edge.Transparency = p < 1, 0.15 + p * 0.85
			ring.Size = dim(1, 30 * p, 1, 30 * p)
		end)
	end
	b.MouseEnter:Connect(function() it.over = true end)
	b.MouseLeave:Connect(function() it.over = false end)
	items[#items + 1] = it
	return it
end
local function sizeOf(id) local k = dock.size[id] return type(k) == "number" and math.clamp(k, 0.6, 2) or 1 end
local function glyph(b, name, size, colour, props)
	local i = icon(b, D.icon[name], size, props)
	bind(function() i.ImageColor3 = colour() end)
	return i
end
local function place(i, name) i.ImageRectOffset = Vector2.new(D.cell * ((D.icon[name] - 1) % D.across), D.cell * ((D.icon[name] - 1) // D.across)) end

-- One button for every function
local buttons = {}
for _, id in IDS do
	local mode = function() return lit(id) and "acc" or "row" end
	local it = item(id, R, R, FULL, mode)
	glyph(it.b, id, 26, onTint(mode), { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5) })
	local name = text(it.b, 12, "semi", function() return WHITE end, { Text = FN[id].short, Position = dim(0.5, 0, 1, 3), AnchorPoint = Vector2.new(0.5, 0), Size = px(R + 14, 16), TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd })
	make("UIStroke", name, { Name = "Aim", Thickness = 1.5, Color = BLACK, Transparency = 0.45 }) -- readable on any game
	if tap[id] then
		local badge = make("Frame", it.b, { AnchorPoint = Vector2.new(0.5, 0.5), Position = dim(1, -7, 0, 7), Size = px(0, 19), AutomaticSize = AUTO.X, ZIndex = 4 })
		make("UISizeConstraint", badge, { MinSize = Vector2.new(19, 19) })
		surface(badge, FULL, "edit")
		local key = text(badge, 11, "semi", "ink", { Size = dim(0, 19, 1, 0), AutomaticSize = AUTO.X, TextXAlignment = Enum.TextXAlignment.Center })
		local pad = make("UIPadding", key, {})
		bind(function()
			local w = L.listen == id and "?" or act.keyName(id)
			local side = UDim.new(0, #w > 1 and 6 or 0)
			badge.Visible, key.Text, pad.PaddingLeft, pad.PaddingRight = act.armed[id] == true, w, side, side
		end)
	end
	buttons[id] = it
end
-- The big one: the first function of the list
local function first() return dock.list[1] end
local mainMode = function() return lit(first()) and "acc" or "row" end
local main = item("main", 0, MAIN, FULL, mainMode)
main.b.AutomaticSize = AUTO.X
local inside = make("Frame", main.b, { Size = dim(0, 0, 1, 0), AutomaticSize = AUTO.X, ZIndex = 2 })
list(inside, 9, true)
make("UIPadding", inside, { PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 19) })
local mainIcon = glyph(inside, "carfly", 22, onTint(mainMode), { LayoutOrder = 1 })
local mainText = text(inside, 16, "semi", onTint(mainMode), { AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0), LayoutOrder = 2 })
local function words(id)
	local fl, go = Car.flying(), active(id)
	if id == "carfly" then return go and "Stop flying" or fl and fl.id == id and fl.land and "Landing" or "Start flying" end
	if id == "roadster" then return go and "Land" or fl and fl.id == id and fl.land and "Landing" or "Take off" end
	return FN[id].name
end
bind(function() place(mainIcon, first()) mainText.Text = words(first()) end)

local soft = function() return "row" end
local more, lock, plus = item("more", SMALL, SMALL, FULL, soft), item("lock", SMALL, SMALL, FULL, function() return unlocked and "acc" or "row" end), item("plus", R, R, FULL, soft)
local MID = { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5) }
local moreIcon = glyph(more.b, "down", 20, function() return L.ink end, MID)
local lockIcon = glyph(lock.b, "lock", 18, onTint(function() return unlocked and "acc" or "row" end), MID)
glyph(plus.b, "plus", 24, function() return L.ink end, MID)

-- What to put there: opens under the bar while it is unlocked
local picker = item("picker", 430, 0, 0.72, function() return "edit" end)
picker.b.AutomaticSize = AUTO.Y
picker.b.Active = true
local box = make("Frame", picker.b, { Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, ZIndex = 2 })
list(box, 6, true, { Wraps = true, VerticalAlignment = Enum.VerticalAlignment.Top })
make("UIPadding", box, { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12) })
local choices = {}
-- Its own size
local sizes = make("Frame", box, { Size = dim(1, 0, 0, 38) })
list(sizes, 6, true)
text(sizes, 14, "medium", "ink", { Text = "Size", Size = dim(0, 0, 1, 0), AutomaticSize = AUTO.X, LayoutOrder = 1 })
local function resize(by)
	if not pick or pick == "plus" then return end
	dock.size[pick] = math.clamp(math.round((sizeOf(pick) + by) * 10) / 10, 0.6, 2)
	save()
	apply()
end
local less = chip(sizes, "–", { order = 2, mode = "soft", size = 17 }, function() resize(-0.1) end)
local percent = text(sizes, 14, "semi", "ink", { Size = dim(0, 50, 1, 0), LayoutOrder = 3, TextXAlignment = Enum.TextXAlignment.Center })
local bigger = chip(sizes, "+", { order = 4, mode = "soft", size = 17 }, function() resize(0.1) end)
chip(sizes, "All this size", { order = 5, mode = "soft" }, function()
	if not pick or pick == "plus" then return end
	local k = sizeOf(pick)
	for i, id in dock.list do if i > 1 or pick == dock.list[1] then dock.size[id] = k end end
	save()
	apply()
end)
bind(function() percent.Text = pick and pick ~= "plus" and math.round(sizeOf(pick) * 100) .. "%" or "" end)

-- Its key, and if you press or hold it
local keys = make("Frame", box, { Size = dim(1, 0, 0, 38) })
list(keys, 6, true)
text(keys, 14, "medium", "ink", { Text = "Key", Size = dim(0, 0, 1, 0), AutomaticSize = AUTO.X, LayoutOrder = 1 })
local function mode_() -- which option of the picked function is its Key mode
	for i, o in pick and FN[pick] and FN[pick].o or {} do if o.name == "Key mode" then return i - 1, o end end
end
local keyChip, keyWord = chip(keys, "", { order = 2, mode = function() return L.listen ~= nil and L.listen == pick and "acc" or "soft" end, pad = 16 }, function() if pick and tap[pick] then act.listen(pick) end end)
local ways = {}
for n, x in { "Press", "Hold" } do
	ways[x] = chip(keys, x, { order = 2 + n, mode = function() local i = mode_() return i and val(pick, i) == x and "acc" or "soft" end }, function()
		local i = mode_()
		if not i then return end
		act.halt(pick)
		put(pick, i, x)
		save()
		apply()
	end)
end
bind(function() keyWord.Text = pick and tap[pick] and act.keyName(pick) or "" end)

local function shape() -- after any change of the list
	if isShut and L.listen and tap[L.listen] and L.listen ~= pick then L.listen = nil end
	keys.Visible = pick ~= nil and tap[pick] == true
	local way = mode_() ~= nil
	for _, c in ways do c.Visible = way end
	for id in tap do act.armed[id] = inCar and true or nil end -- the keys work in every car, with or without the bar
	local move_ = pick ~= nil and pick ~= "plus" and not table.find(dock.list, pick) -- a move of the fan: only its key
	sizes.Visible = pick ~= "plus" and not move_
	for id, c in choices do c.Visible = not move_ and table.find(dock.list, id) == nil end
	if choices.away then choices.away.Visible = pick ~= "plus" and not move_ and #dock.list > 1 end
	save()
	apply()
end
local function choose(id)
	local i = pick == "plus" and #dock.list + 1 or table.find(dock.list, pick)
	if not i then return end
	local old = dock.list[i]
	if old and tap[old] and active(old) then act.halt(old) end
	if id == "away" then table.remove(dock.list, i) dock.free[old], dock.size[old] = nil, nil
	else
		dock.list[i] = id
		if old then dock.free[id], dock.free[old], dock.size[id], dock.size[old] = dock.free[old], nil, dock.size[old], nil end
		local new, from = buttons[id], old and buttons[old] or plus
		new.x, new.y, new.s, new.size = from.x, from.y, 0.4, from.size -- it comes out of the old one
	end
	pick = nil
	shape()
end
for n, id in IDS do choices[id] = chip(box, FN[id].short, { order = n, mode = "soft" }, function() choose(id) end) end
choices.away = chip(box, "Take away", { order = 99, mode = "soft" }, function() choose("away") end)

local function setOpen(x) if open ~= x then open, since = x, os.clock() end if not x then pick, fan = nil, false if L.listen and isShut then L.listen = nil end if unlocked then unlocked = false apply() end end end
local function use(id, it)
	if unlocked then return end
	it.pop()
	local before = lit(id)
	click(id)
	if it == main and not before and (id == "carfly" or id == "roadster") and active(id) then setOpen(true) end
end
press(more.b, function() more.pop() setOpen(not open) end)
press(lock.b, function()
	lock.pop()
	unlocked, pick = not unlocked, nil
	shape()
	place(lockIcon, unlocked and "unlock" or "lock")
	say(unlocked and "Unlocked. Drag a button, or click it to change it." or "Locked.")
	save()
	apply()
end)
press(plus.b, function() pick = pick ~= "plus" and "plus" or nil plus.pop() shape() end)

local function mouse() local m = UIS:GetMouseLocation() return m.X / zoom.Scale, m.Y / zoom.Scale end
local function grab(it, id)
	it.b.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		local which = id or first()
		if unlocked then
			Run.RenderStepped:Wait() -- the position is one frame late
			local x, y = mouse()
			drag = { it = it, id = which, x = x, y = y, ox = it == main and dock.x or it.x - x, oy = it == main and dock.y or it.y - y, moved = false }
		elseif HOLDS[which] and act.holds(which) then
			it.pop()
			if active(which) then act.halt(which) elseif Car.need() and act.begin(which) then held = which end
		end
	end)
	press(it.b, function() local which = id or first() if not (HOLDS[which] and act.holds(which)) then use(which, it) end end)
end
grab(main)
for id, it in buttons do grab(it, id) end

local W, H = 1, 1
local inRow, upward = {}, false
local function layout()
	W, H = view.X / zoom.Scale, view.Y / zoom.Scale
	main.size = sizeOf(first())
	for id, it in buttons do if it.s < 0.02 or not (drag and drag.it == it) then it.size = id == first() and 1 or sizeOf(id) end end
	local tall = MAIN * main.size
	main.w = main.b.AbsoluteSize.X / math.max(zoom.Scale * main.scale.Scale, 0.01) * main.size
	local side = open and 2 or 1
	local wide = main.w + side * (SMALL + GAP)
	local rest = {}
	for i = 2, #dock.list do rest[#rest + 1] = dock.list[i] end
	inRow = {}
	for _, id in rest do if not dock.free[id] and not (drag and drag.moved and drag.id == id and drag.it ~= main) then inRow[#inRow + 1] = buttons[id] end end
	if unlocked and #dock.list < MOST then inRow[#inRow + 1] = plus end
	local cx = math.clamp(dock.x * W, wide / 2 + 8, math.max(wide / 2 + 8, W - wide / 2 - 8))
	local cy = math.clamp(dock.y * H, tall / 2 + 8, math.max(tall / 2 + 8, H - tall / 2 - 8))
	upward = cy > H * 0.6 -- low on the screen: the buttons come out at the top
	for _, it in items do it.want = 0 end
	main.tx, main.ty = cx - side * (SMALL + GAP) / 2, cy
	more.tx, more.ty = main.tx + main.w / 2 + GAP + SMALL / 2, cy
	lock.tx, lock.ty = more.tx + (open and SMALL + GAP or 0), cy
	local seated = seated and isShut -- the menu has the same buttons as tiles
	if seated then main.want, more.want, lock.want = 1, 1, open and 1 or 0 end
	-- Rows, as wide as their buttons need
	local lines = {}
	for _, it in inRow do
		local l, w = lines[#lines], (R + 8) * it.size
		if not l or l.w + GAP + w > WIDE then l = { w = -GAP, h = 0 } lines[#lines + 1] = l end
		l[#l + 1] = it
		l.w += GAP + w
		l.h = math.max(l.h, (R + UNDER) * it.size)
	end
	local dir, edge = upward and -1 or 1, cy + (upward and -1 or 1) * (tall / 2 + GAP)
	local n = 0
	for _, l in lines do
		local x = math.clamp(cx, l.w / 2 + 8, math.max(l.w / 2 + 8, W - l.w / 2 - 8)) - l.w / 2
		local top = upward and edge - l.h or edge
		for _, it in ipairs(l) do -- l also holds w and h
			n += 1
			local w = (R + 8) * it.size
			if open then it.tx, it.ty = x + w / 2, top + (l.h - UNDER * it.size) / 2 else it.tx, it.ty = main.tx, cy end
			it.want = seated and open and os.clock() - since > (n - 1) * 0.035 and 1 or 0
			x += w + GAP
		end
		edge += dir * (l.h + GAP)
	end
	for i, id in rest do
		local at, it = dock.free[id], buttons[id]
		if at then
			local half = R * it.size / 2 + 6
			it.tx, it.ty = math.clamp(at[1] * W, half, W - half), math.clamp(at[2] * H, half, H - half - UNDER * it.size)
			if not open then it.tx, it.ty = main.tx, cy end
			it.want = seated and open and os.clock() - since > (i - 1) * 0.035 and 1 or 0
		end
	end
	-- The fan: an arc under the Show button, or over it when there is no room below
	local home = fan and table.find(dock.list, "carshow") and buttons.carshow
	if home then
		local alone, k, up_ = dock.free.carshow ~= nil, home.size, upward
		if dock.list[1] == "carshow" then home = main end
		if alone then up_ = home.ty > H * 0.6 end
		local to, show_ = up_ and -1 or 1, {}
		for _, id in MOVES do if not table.find(dock.list, id) then show_[#show_ + 1] = id end end
		local r, step = 172 * k, 0.45
		local half = step * (#show_ - 1) / 2
		local y0 = (alone and home.ty or edge - to * (R / 2 + UNDER) * k) - to * (r * math.cos(half) - (alone and R * k * 1.45 or R * k * 1.15 + UNDER))
		local reach = r * math.sin(half) + (R / 2 + 10) * k
		local mid = math.clamp(home.tx, reach, math.max(reach, W - reach))
		for i, id in show_ do
			local it, a = buttons[id], (i - 1) * step - half
			it.size = k
			if not (drag and drag.moved and drag.id == id) then
				it.tx, it.ty = mid + math.sin(a) * r, y0 + to * math.cos(a) * r
				it.want = seated and open and os.clock() - fan > (i - 1) * 0.04 and 1 or 0
			end
		end
		if not alone then edge = y0 + to * (r + (R / 2 + UNDER) * k + GAP) end
	end
	for _, id in MOVES do local it = buttons[id] if it.want == 0 and it.s < 0.02 and not table.find(dock.list, id) then local b = buttons.carshow it.tx, it.ty = b.tx, b.ty end end
	picker.h = picker.b.AbsoluteSize.Y / math.max(zoom.Scale * picker.scale.Scale, 0.01)
	picker.tx = math.clamp(cx, picker.w / 2 + 8, math.max(picker.w / 2 + 8, W - picker.w / 2 - 8))
	picker.ty = edge + dir * (GAP / 2 + picker.h / 2)
	local alone = pick and dock.free[pick] and buttons[pick]
	if alone then -- next to a button that stands alone, never over it
		local half = R * alone.size / 2
		local below = alone.ty + half + UNDER * alone.size + GAP + picker.h < H
		picker.tx = math.clamp(alone.tx, picker.w / 2 + 8, math.max(picker.w / 2 + 8, W - picker.w / 2 - 8))
		picker.ty = below and alone.ty + half + UNDER * alone.size + GAP + picker.h / 2 or alone.ty - half - GAP * 1.5 - picker.h / 2
	end
	picker.want = seated and open and unlocked and pick and 1 or 0
end
local function dropped()
	local d = drag
	drag = nil
	if not d.moved then
		pick = pick ~= d.id and d.id or nil
		d.it.pop()
		return shape()
	end
	if d.it == main then return save() end
	local i = table.find(dock.list, d.id)
	if not i then -- out of the fan: it gets its own place on the screen
		if #dock.list >= MOST then return say("The bar is full.") end
		i = #dock.list + 1
		dock.list[i] = d.id
	end
	local x, y = d.it.x, d.it.y
	local close, dist = nil, 1e9
	for _, it in inRow do local far = (it.tx - x) ^ 2 + (it.ty - y) ^ 2 if far < dist then close, dist = it, far end end
	if not close then close, dist = main, (main.tx - x) ^ 2 + (main.ty + MAIN + R / 2 - y) ^ 2 end
	if math.sqrt(dist) < R * math.max(close.size, d.it.size) + 14 then -- back in the row, where you let go
		dock.free[d.id] = nil
		table.remove(dock.list, i)
		local to = buttons[close.name] and table.find(dock.list, close.name)
		table.insert(dock.list, to and math.max(to + (x > close.tx and 1 or 0), 2) or #dock.list + 1, d.id)
	else dock.free[d.id] = { x / W, y / H } end
	shape()
end
local function spring(it, dt)
	for _ = 1, 2 do
		local h = dt / 2
		it.vs += ((it.want - it.s) * 340 - it.vs * 24) * h
		it.s += it.vs * h
		it.vx += ((it.tx - it.x) * 300 - it.vx * 27) * h
		it.vy += ((it.ty - it.y) * 300 - it.vy * 27) * h
		it.x += it.vx * h
		it.y += it.vy * h
	end
end
local wasMain, wasMove
local function frame(dt)
	dt = math.min(dt, 1 / 25)
	local has = Car.find() ~= nil
	if has ~= inCar then
		inCar = has
		if not has then held = nil for id in tap do if active(id) then act.halt(id) end end end
		shape()
	end
	local now = has and isOn("cardock")
	if now ~= seated then
		seated = now
		if now then
			layout()
			for _, it in items do if it.s < 0.02 then it.x, it.y = main.tx, main.ty - 60 end end
		else
			setOpen(false)
			drag, held = nil, nil
		end
		shape()
	end
	if held and not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then if active(held) then act.halt(held) end held = nil end
	local t = os.clock()
	if drag then
		local x, y = mouse()
		if (x - drag.x) ^ 2 + (y - drag.y) ^ 2 > 36 and not drag.moved then drag.moved = true pick = nil end
		if not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then dropped()
		elseif drag.moved then
			if drag.it == main then dock.x, dock.y = math.clamp(drag.ox + (x - drag.x) / W, 0, 1), math.clamp(drag.oy + (y - drag.y) / H, 0, 1)
			else drag.it.tx, drag.it.ty = x + drag.ox, y + drag.oy end
		end
	end
	local move_ = Car.moving and Car.moving()
	if move_ ~= wasMove then wasMove = move_ runBinds() end
	local say_ = words(first())
	if say_ ~= wasMain then wasMain = say_ mainText.Text = say_ end
	layout()
	if drag and drag.moved and drag.it ~= main then
		local x, y = mouse()
		drag.it.tx, drag.it.ty, drag.it.want = x + drag.ox, y + drag.oy, 1.12
	end
	for i, it in items do
		if it.want == 0 and it.s < 0.02 then
			if it.b.Visible then it.b.Visible, it.s, it.vs = false, 0, 0 end
			if it.want == 0 then it.x, it.y, it.vx, it.vy = it.tx, it.ty, 0, 0 if it ~= main and it ~= picker and not open then local from = fan and not table.find(dock.list, it.name) and buttons[it.name] and buttons.carshow or main it.x, it.y = from.x, from.y end end
			continue
		end
		if it.want == 1 and it.over and it ~= picker then it.want = 1.06 end
		spring(it, dt)
		it.b.Visible = true
		it.b.Position = px(it.x, it.y)
		it.scale.Scale = math.max(it.s * it.size, 0.01)
		local sway = unlocked and it ~= picker and it ~= lock and it ~= more and not (drag and drag.it == it) -- unlocked buttons swing a little
		it.b.Rotation = sway and math.sin(t * 9 + i * 1.7) * (it == main and 0.6 or 1.6) or 0
		it.glow(dt, it == main and (lit(first()) and 1 or 0.55) or buttons[it.name] and (lit(it.name) and 1 or pick == it.name and 0.8 or 0) or it == lock and unlocked and 1 or 0, t + i * 0.4)
	end
	moreIcon.Rotation += ((open and 180 or 0) - moreIcon.Rotation) * (1 - math.exp(-dt * 14))
end
bind(function()
	zoom.Scale = L.ui * val("cardock", 0) / 100
	layer.Size = px(view.X / zoom.Scale, view.Y / zoom.Scale)
end)
act.camera.parts.cardock = frame
table.insert(act.camera.order, "cardock")
Car.dock = { data = dock, items = items, buttons = buttons, picker = picker, key = keyChip, ways = ways, less = less, bigger = bigger, main = main, more = more, lock = lock, plus = plus, choices = choices, shape = shape, open = setOpen, fan = function() return fan end, moves = MOVES, state = function() return seated, open, unlocked, pick end }

---------------------------------------------------------------- the tiles of the Vehicle page
local waiting = {}
local function panel(f)
	local r = make("Frame", rows, { Size = dim(1, -2, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	surface(r, 0.72, "row")
	local opts = make("Frame", r, { Position = px(14, 12), Size = dim(1, -28, 0, 0), AutomaticSize = AUTO.Y, ZIndex = 2 })
	list(opts, 9)
	make("UIPadding", opts, { PaddingBottom = UDim.new(0, 14) })
	text(opts, 15, "semi", "ink", { Text = f.name, Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	text(opts, 13, "normal", "dim", { Text = f.does, TextWrapped = true, Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	if act.star then act.star(r, f, { AnchorPoint = Vector2.new(1, 0), Position = dim(1, -8, 0, 4) }) end
	if buttons[f.id] then
		local line = make("Frame", opts, { Size = dim(1, 0, 0, 38), LayoutOrder = nextOrder() })
		text(line, 14, "normal", "dim", { Text = "On the screen", Size = dim(0, 150, 1, 0) })
		local seg = make("Frame", line, { Position = px(160, 0), Size = dim(1, -160, 0, 38), ZIndex = 2 })
		list(seg, 5, true)
		for n, x in { "Show", "Hide" } do
			chip(seg, x, { order = n, mode = function() return (table.find(dock.list, f.id) ~= nil) == (n == 1) and "acc" or "soft" end }, function()
				local i = table.find(dock.list, f.id)
				if n == 1 and not i then
					if #dock.list >= MOST then return say("The bar is full.") end
					dock.list[#dock.list + 1] = f.id
				elseif n == 2 and i then
					if #dock.list == 1 then return say("Keep one button.") end
					table.remove(dock.list, i)
					dock.free[f.id] = nil
				end
				shape()
			end)
		end
	end
	for i, o in f.o do if special[o.type] then special[o.type](opts) else control(opts, f, i - 1, o) end end
end
local function tile(parent, f, n)
	local mode = function() return lit(f.id) and "acc" or "row" end
	local b = make("TextButton", parent, { LayoutOrder = n })
	surface(b, 0.72, mode)
	glyph(b, f.id, 24, onTint(mode), { Position = px(12, 11) })
	text(b, 14, "semi", onTint(mode), { Text = f.short, Position = dim(0, 13, 1, -29), Size = dim(1, -18, 0, 18), TextTruncate = Enum.TextTruncate.AtEnd })
	if f.tag == "New" then
		local t = make("Frame", b, { Position = px(44, 13), Size = px(0, 20), AutomaticSize = AUTO.X, ZIndex = 2 })
		list(t, 0, true)
		tagOn(t, f.tag, 1)
	end
	local dots = make("TextButton", b, { AnchorPoint = Vector2.new(1, 0), Position = dim(1, -5, 0, 5), Size = px(34, 34), ZIndex = 4 })
	local g = make("ImageLabel", dots, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = px(17, 17), Image = sprite, ImageRectSize = Vector2.new(D.cell, D.cell), ImageRectOffset = Vector2.new(D.cell * (#D.pages - 1), 0), ZIndex = 4 })
	bind(function() g.ImageColor3 = mode() == "acc" and onTint(mode)() or S.open == f.id and L.ink or L.dim end)
	press(dots, function() S.open = S.open ~= f.id and f.id or false save() redraw() end) -- only its settings
	press(b, function()
		click(f.id)
		if S.open ~= f.id then S.open = f.id save() redraw() end
	end)
end
function act.tiles(f)
	if f then waiting[#waiting + 1] = f return end
	local groups, names = {}, {}
	for _, x in waiting do
		if not groups[x.group] then groups[x.group] = {} names[#names + 1] = x.group end
		table.insert(groups[x.group], x)
	end
	table.clear(waiting)
	for _, g in names do
		local head = make("Frame", rows, { Size = dim(1, -2, 0, 20), LayoutOrder = nextOrder() })
		text(head, 13, "medium", "dim", { Text = g, Position = px(3, 0), Size = UDim2.fromScale(1, 1) })
		local grid = make("Frame", rows, { Size = dim(1, -2, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
		local cells = make("UIGridLayout", grid, { SortOrder = Enum.SortOrder.LayoutOrder, CellPadding = UDim2.fromOffset(8, 8) })
		bind(function() cells.CellSize = dim(0.25, -6, 0, math.round(56 + 22 * L.ts)) end)
		local shown_
		for n, x in groups[g] do tile(grid, x, n) if S.open == x.id then shown_ = x end end
		if shown_ then panel(shown_) end
	end
end

end) into = binds if not ok then warn("Zeko page vehicle4-buttons.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Show moves: donut, wheelie, two wheels, hop and flip, corkscrew, car dance.
-- They move the real car, so other players see them. Every move ends flat on the wheels.
local Car, active, FLAT = act.car, act.active, Vector3.new(1, 0, 1)
local flat, soft, ground = Car.flat, Car.soft, Car.ground
local LOOPS = { donut = true, wheelie = true, twowheels = true, cardance = true }
local TAU = math.pi * 2
local m -- the move that runs

-- Where the car can touch the road, seen from its middle: the wheels, and the corners of the body a bit higher
local function feet(c, rest)
	local mid, half = c.offset.Position, c.size / 2
	local front, back, wide = mid.Z - half.Z * 0.62, mid.Z + half.Z * 0.62, half.X * 0.9
	local z0, z1, x1 = 0, 0, 0
	for _, p in c.loose do
		local at = c.root.CFrame:PointToObjectSpace(p.Position) - mid
		if math.abs(at.X) > half.X * 0.35 and math.abs(at.Z) < half.Z and at.Y < half.Y * 0.4 then z0, z1, x1 = math.min(z0, at.Z), math.max(z1, at.Z), math.max(x1, math.abs(at.X)) end
	end
	if z0 < -half.Z * 0.3 and z1 > half.Z * 0.3 then front, back, wide = mid.Z + z0, mid.Z + z1, math.min(x1 + 0.4, half.X) end
	local list_, clear_ = {}, math.min(half.Y * 0.4, 1.1)
	for _, side in { -1, 1 } do
		for _, z in { front, back } do list_[#list_ + 1] = Vector3.new(mid.X + wide * side, -rest, z) end
		for _, z in { mid.Z - half.Z, mid.Z + half.Z } do
			list_[#list_ + 1] = Vector3.new(mid.X + half.X * side, -rest + clear_, z)
			list_[#list_ + 1] = Vector3.new(mid.X + half.X * side * 0.8, -rest + half.Y * 2, z * 0.6) -- the roof
		end
	end
	return list_
end
-- How high the middle must be so that nothing goes into the road
local function lift(pose)
	local low = 0
	for _, p in m.feet do low = math.max(low, -(pose * p).Y) end
	return low
end

local function drop()
	if not m then return end
	local old = m
	m = nil
	if old.rig then
		old.rig.off()
		if old.root.Parent and not old.root.Anchored then old.root.AssemblyLinearVelocity, old.root.AssemblyAngularVelocity = old.v + Vector3.yAxis * math.min(old.root.AssemblyLinearVelocity.Y, 0), Vector3.zero end
	end
	Car.letGo()
	if LOOPS[old.id] then act.stopped(old.id) end
end
local function begin(id)
	local c = Car.need()
	if not c then return false end
	local f = Car.flying()
	if f then -- in the air only the two that need no road
		if LOOPS[id] or not f.rig or f.land then say("Land first.") return false end
		if not f.trick then
			local _, s = Car.keys()
			if id == "carhop" then act.run.cartrick.once() else f.trick = { at = os.clock(), pitch = 0, roll = s > 0 and -1 or 1, spin = s > 0 and -1 or 1, time = 1.3 } end
		end
		return
	end
	local h = ground(c.root.Position, 40)
	if not m and (not h or h > 11) then say("Get on the ground first.") return false end
	if m and not LOOPS[m.id] then return false end -- let the jump finish
	if not LOOPS[id] then
		local up = workspace:Raycast(c.root.Position, Vector3.yAxis * (val(id, 1) + c.size.Z / 2 + 6), Car.ray)
		if up then say("Not enough room above.") return false end
	end
	if Car.stopRoute then Car.stopRoute() end
	local old = m
	if old and old.root ~= c.root then drop() old = nil end
	if old and LOOPS[old.id] and old.id ~= id then act.stopped(old.id) end
	local v = c.root.AssemblyLinearVelocity * FLAT
	local yaw = old and old.yaw or flat(c.root.CFrame.LookVector)
	local rest = old and old.rest or math.clamp(h, 0.5, 9)
	m = { id = id, root = c.root, at = os.clock(), rig = old and old.rig, yaw = yaw, rest = rest, v = old and old.v or v, speed = (old and old.v or v):Dot(yaw), p = old and old.p or 0, r = old and old.r or 0, up = old and old.up or Vector3.yAxis, power = 0, side = 1 }
	m.feet = old and old.feet or feet(c, rest)
	local fwd, s = Car.keys()
	if s ~= 0 then m.side = s end
	if id == "carhop" then
		local how = val(id, 2)
		if how == "Front flip" then m.flip = -1 elseif how == "Back flip" then m.flip = 1 elseif how == "Roll" then m.roll = -m.side
		elseif how == "By your keys" then if s ~= 0 then m.roll = -s elseif fwd < 0 then m.flip = 1 else m.flip = -1 end end
		m.high = math.max(val(id, 1), (m.flip and c.size.Z or m.roll and c.size.X or 0) * 0.7)
		m.time = math.clamp(math.sqrt(m.high) * 0.31, 0.9, 2.2)
	elseif id == "corkscrew" then
		m.high = math.max(val(id, 1), c.size.X)
		m.turns = val(id, 2)
		m.time = math.clamp(math.sqrt(m.high) * 0.33, 1.2, 2.6) * (0.75 + 0.25 * m.turns)
	end
end
for id in LOOPS do act.run[id] = { start = function() return begin(id) end, stop = function() if m and m.id == id then m.out = os.clock() end end } end
act.twin = { carhop = "cartrick", cartrick = "carhop" } -- one key may do both: the same trick on the ground and in the air
for _, id in { "carhop", "corkscrew" } do act.run[id] = { once = function() begin(id) end } end

-- Driving during a move: W faster, S slower and back, A and D steer
local function drive(dt, top, turn)
	local f, s = Car.keys()
	if active("carboost") or active("carnitro") then top *= 1.8 end
	if active("carbrake") then m.speed -= m.speed * soft(dt, 4)
	elseif f > 0 then if m.speed < top then m.speed = math.min(m.speed + 50 * dt, top) end
	elseif f < 0 then m.speed = math.max(m.speed - 80 * dt, -25)
	else m.speed -= math.sign(m.speed) * math.min(math.abs(m.speed), 14 * dt) end
	if m.speed > top then m.speed -= (m.speed - top) * soft(dt, 1.5) end
	m.yaw = flat(CFrame.Angles(0, -s * math.rad(turn) * math.clamp(m.speed / 35, -1, 1) * dt, 0) * m.yaw)
	m.v = m.v:Lerp(m.yaw * m.speed, soft(dt, 9))
	return s
end
local function smooth(t) return t * t * (3 - 2 * t) end
local function show(dt, c)
	if not m then return end
	if not c or c.root ~= m.root or Car.flying() then return drop() end
	if not m.rig then
		if not Car.awake(c) then m.at = os.clock() return true end
		m.rig = Car.rig(c.root)
	end
	if not m.rig.go.Parent then return drop() end
	if c.root.Anchored then c.root.Anchored = false end
	local t, id = os.clock() - m.at, m.id
	local at = c.root.Position
	local hit = workspace:Raycast(at + Vector3.yAxis * 2, Vector3.yAxis * -600, Car.ray)
	if not hit then return drop() end
	m.power += ((m.out and 0 or 1) - m.power) * soft(dt, m.out and 9 or 5)
	-- The road under the car, also when it goes up or down a hill
	m.up = m.up:Lerp(hit.Normal.Y > 0.75 and hit.Normal or Vector3.yAxis, soft(dt, 8)).Unit

	local pitch, roll, spin, jump, rise = 0, 0, CFrame.identity, 0, 0
	if id == "donut" then
		local f, s = Car.keys()
		if s ~= 0 then m.side = s end
		m.dir = (m.dir or m.side) + (m.side - (m.dir or m.side)) * soft(dt, 4)
		local rate = -math.rad(val(id, 2)) * m.dir * m.power
		m.yaw = flat(CFrame.Angles(0, rate * dt, 0) * m.yaw)
		local right = m.yaw:Cross(Vector3.yAxis)
		m.centre = (m.centre or m.v):Lerp(flat(workspace.CurrentCamera.CFrame.LookVector) * f * 30, soft(dt, 2.5))
		m.v = m.centre + (right * 0.85 * math.sign(rate) + m.yaw * 0.5) * math.abs(rate) * val(id, 3)
		roll = math.rad(5) * m.dir
		if active("carbrake") and not m.out then act.halt(id) end
	elseif id == "wheelie" then
		drive(dt, val(id, 2), 70)
		pitch = math.rad(val(id, 3) + math.sin(t * 3.1) * 2.5)
	elseif id == "twowheels" then
		drive(dt, val(id, 2), 60)
		roll = -math.rad(val(id, 3) + math.sin(t * 2.6) * 2.5) * m.side
	elseif id == "cardance" then
		drive(dt, 30, 60)
		local beat = t * val(id, 2) / 60
		local n, part = math.floor(beat) % 8, beat % 1
		local a = math.sin(part * math.pi)
		if n == 0 or n == 2 then pitch = math.rad(15) * a elseif n == 1 then pitch = -math.rad(12) * a
		elseif n == 3 or n == 5 then roll = math.rad(18) * a elseif n == 4 then roll = -math.rad(18) * a
		else jump = 4 * part * (1 - part) * 2.6 * m.power end
	else
		local k = math.clamp(t / m.time, 0, 1)
		jump = 4 * k * (1 - k) * m.high
		rise = 4 * (1 - 2 * k) * m.high / m.time
		local round = smooth(math.clamp((k - 0.06) / 0.84, 0, 1)) * TAU
		if id == "corkscrew" then spin = CFrame.Angles(0, -round * m.side, 0) * CFrame.Angles(0, 0, -round * m.turns * m.side)
		elseif m.flip then spin = CFrame.Angles(round * m.flip, 0, 0) elseif m.roll then spin = CFrame.Angles(0, 0, round * m.roll) end
	end
	local quick = soft(dt, id == "cardance" and 22 or 7)
	m.p += (pitch * m.power - m.p) * quick
	m.r += (roll * m.power - m.r) * quick
	local look = (m.yaw - m.up * m.yaw:Dot(m.up)).Unit
	local pose = CFrame.lookAt(Vector3.zero, look, m.up) * CFrame.Angles(m.p, 0, 0) * CFrame.Angles(0, 0, m.r) * spin
	local want = hit.Position.Y + math.max(m.rest + jump, lift(pose))
	local v = Car.clear(c, m.v, dt) * FLAT
	if (v - m.v).Magnitude > 1 then m.speed = v:Dot(m.yaw) if id ~= "donut" then m.v = v end end -- a wall stops it
	m.rig.go.VectorVelocity = v + Vector3.yAxis * math.clamp((want - at.Y) * 18 + rise, -90, 150)
	m.rig.face.CFrame = pose
	if m.out and (math.abs(m.p) + math.abs(m.r) < 0.02 and m.power < 0.06 or os.clock() - m.out > 1.5) then
		if id == "donut" then m.v = m.centre end
		return drop()
	end
	if not LOOPS[id] and t >= m.time and (at.Y - want < 0.4 or t > m.time + 1.5) then return drop() end
	return true
end
Car.steps.show = show
Car.moving, Car.stopShow = function() return m and not m.out and m.id or nil end, drop
Car.showing = function() return m end
act.off[#act.off + 1] = drop

end) into = binds if not ok then warn("Zeko page vehicle5-show.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- World page: only what you see on your own screen. The game's own values are kept and given back
local Light = game:GetService("Lighting")

local kit = act.kit
local base, keep, part = kit.base, kit.keep, kit.part

-- The game's own effects, looked up twice a second
local air, dark, looked = nil, {}, 0
local function look()
	if os.clock() - looked < 0.5 then return end
	looked, air, dark = os.clock(), nil, {}
	for _, from in { Light, workspace.CurrentCamera } do
		for _, e in from:GetChildren() do
			if e:IsA("Atmosphere") then air = air or e elseif e:IsA("ColorCorrectionEffect") then dark[#dark + 1] = e end
		end
	end
end

part("bright", function()
	look()
	local k = val("bright", 0) / 100
	local lit_ = math.min(1, 0.4 + 0.75 * k)
	local night = math.clamp((0.1 - Light:GetSunDirection().Y) / 0.2, 0, 1) -- extra light only while the sun is down
	for _, prop in { "Ambient", "OutdoorAmbient" } do
		local c = base("bright", Light, prop)
		keep("bright", Light, prop, Color3.new(math.max(c.R, lit_), math.max(c.G, lit_), math.max(c.B, lit_)))
	end
	keep("bright", Light, "Brightness", math.max(base("bright", Light, "Brightness"), 2 * k))
	keep("bright", Light, "ExposureCompensation", math.max(base("bright", Light, "ExposureCompensation"), 0) + 0.7 * k * night)
	keep("bright", Light, "GlobalShadows", false)
	for _, e in dark do if base("bright", e, "Brightness") < 0 then keep("bright", e, "Brightness", 0) end end -- games darken the picture with these
end)

local passed = 0
part("time", function(dt, first)
	if first or val("time", 1) == "Stand still" then passed = 0 else passed += dt / 30 end -- an hour takes half a minute
	keep("time", Light, "ClockTime", (val("time", 0) + passed) % 24)
end)

part("haze", function()
	look()
	local k = val("haze", 0) / 100
	if air then
		keep("haze", air, "Density", k == 0 and 0 or 0.2 + 0.55 * k)
		keep("haze", air, "Haze", 3 * k)
	end
	keep("haze", Light, "FogStart", k == 0 and 1e6 or 0)
	keep("haze", Light, "FogEnd", k == 0 and 1e6 or 2500 * 0.02 ^ k)
end)

-- Rain and snow: particles, beams and drops with such a name
local WORDS = { rain = 1, rains = 1, raining = 1, rainfall = 1, raindrop = 1, raindrops = 1, drizzle = 1, snow = 1, snowing = 1, snowfall = 1, snowflake = 1, snowflakes = 1, hail = 1, blizzard = 1, weather = 1 }
local function named(o)
	for word in o.Name:gsub("(%l)(%u)", "%1 %2"):lower():gmatch("%a+") do if WORDS[word] then return true end end
	return false
end
local found, halt = {}, nil
local function check(o)
	local fx = o:IsA("ParticleEmitter") or o:IsA("Beam") or o:IsA("Trail")
	if not fx and not (o:IsA("BasePart") and o:IsDescendantOf(workspace.CurrentCamera)) then return end
	local up = o.Parent
	if named(o) or up and up ~= workspace and (named(up) or up:IsA("Attachment") and up.Parent and named(up.Parent)) then found[o] = fx and "Enabled" or "LocalTransparencyModifier" end
end
part("weather", function(_, first)
	if first then halt = kit.sweep(check, function() if not next(found) and not isShut then say("No rain or snow right now. It gets hidden when it starts.") end end) end
	for o, prop in found do
		if not o.Parent then found[o] = nil kit.forget("weather", o)
		elseif prop == "Enabled" then
			if o.Enabled then keep("weather", o, "Enabled", false) if o:IsA("ParticleEmitter") then o:Clear() end end
		else keep("weather", o, prop, 1) end
	end
end, function() if halt then halt() halt = nil end table.clear(found) end)

-- One extra colour layer of our own
local LOOKS = { Warm = { rgb(255, 226, 190), 0.12, 0.08 }, Cold = { rgb(196, 222, 255), 0, 0.08 }, Vivid = { WHITE, 0.55, 0.12 }, Film = { rgb(255, 240, 222), -0.28, 0.22 }, ["Black and white"] = { WHITE, -1, 0.15 } }
local layer
local function plain() if layer then layer:Destroy() layer = nil end end
bind(function()
	if not isOn("look") or not alive then return plain() end
	layer = layer or make("ColorCorrectionEffect", Light, { Name = game:GetService("HttpService"):GenerateGUID(false) })
	local l, k = LOOKS[val("look", 0)], val("look", 1) / 100
	layer.TintColor, layer.Saturation, layer.Contrast = WHITE:Lerp(l[1], k), l[2] * k, l[3] * k
end)

act.off[#act.off + 1] = function() if halt then halt() end plain() end

end) into = binds if not ok then warn("Zeko page world.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Farm: finds what can be collected, or learns it when you collect it yourself, and then collects it.
-- It stays away from jobs, shops, races and teleports, and leaves a game window that opens anyway.
-- act.farm = the engine. It only touches your own character.
local CS, Pl, Run, Path = game:GetService("CollectionService"), game:GetService("Players"), game:GetService("RunService"), game:GetService("PathfindingService")
local UIS, Http, me = game:GetService("UserInputService"), game:GetService("HttpService"), game:GetService("Players").LocalPlayer
local FILE = "Zeko/farm/" .. tostring(game.GameId) .. ".json"
pcall(makefolder, "Zeko/farm")
local F = { groups = {}, no = {}, avoid = {}, move = "Auto", speed = 90, got = 0, state = "idle", log = {} }

---------------------------------------------------------------- words
local function set(s) local t = {} for w in s:gmatch("%S+") do t[#t + 1] = w:gsub("_", " ") end return t end
local GOOD = set("gingerbread coin cash money gem diamond crystal orb token ticket star candy present gift stocking egg crate chest loot drop pickup collect treasure ruby emerald gold heart key shard fruit apple berry mushroom flower shell scrap ore rock wood log trash pumpkin snowflake cookie bag battery fuel xp point reward bonus food herb fish bone skull box package parcel pollen honey seed crop plant feather ring pearl relic artifact")
local VERB = set("collect pick take grab loot open harvest claim gather mine chop search steal smash dig")
local BAD = set("door buy shop robux gamepass purchase teleport portal kill lava seat sit vip ride dealer light elevator lift talk npc checkpoint queue race join donat invite group store sell upgrade customi leaderboard start_job sign toggle wall floor road barrier water zone trigger region border billboard toilet button unlock vehicle check_in investigate drop_off dropoff podium pad machine detector spawn_location enter dealership exit trade rebirth reset hire rent")
local GAME = set("job delivery dealer dealership podium purchase shop store race teleport portal heist bank garage customi npc quest tutorial spawn_pad afk gamepass")
local PAD = set("zone pad trigger portal teleport podium shop purchase buy queue afk job enter detector dealership")
local WET = set("water ocean sea lake river")
local LIVE = set("collect pickup coin drop loot spawner spawned orb gem item reward")
local DECOR = set("decor foliage building structure interior exterior furniture scaffold vehicles visual lod props terrain scenery map lobby")
local TAKE = set("collect pickup claim grab take loot harvest")
local function plain(n) return (n:gsub("(%l)(%u)", "%1 %2")) end
local function has(s, list) -- short words must stand at the start of a word: no "orb" in "forbidden"
	s = plain(s):lower()
	for _, w in list do
		local from = 1
		while true do
			local a, b = s:find(w, from, true)
			if not a then break end
			local pre, post = s:sub(a - 1, a - 1), s:sub(b + 1, b + 2)
			if a == 1 or not pre:match("%l") then if #w > 4 or post == "" or not post:match("^%l") or post:match("^e?s") then return w end end
			from = b + 1
		end
	end
end
local GENERIC = {}
for _, w in set("part meshpart model handle main hitbox primary root rootpart union touch detector sphere cube attachment ? mesh base") do GENERIC[w] = true end
local function clean(n)
	if n:match("^%x+%-%x+%-%x+") or #n > 12 and n:match("^[%x{}%-]+$") then return "?" end
	n = n:gsub("[%d_%-#%.%(%)%s]+$", "")
	n = n:gsub("(%l)%u$", "%1") -- BoxA, BoxB
	return n == "" and "?" or n
end
-- What one is worth: the middle of the last ones, so a bonus that comes by itself doesn't count
local function learn(g, by)
	g.last = g.last or {}
	table.insert(g.last, by)
	if #g.last > 9 then table.remove(g.last, 1) end
	local s = table.clone(g.last)
	table.sort(s)
	g.worth = s[(#s + 1) // 2]
end

---------------------------------------------------------------- things in the world
local function sizeOf(o) return o:IsA("Model") and o:GetExtentsSize() or o:IsA("BasePart") and o.Size or Vector3.zero end
local function big(o) -- how big it looks: many things sit in a large box nobody sees
	local s = sizeOf(o)
	local m = math.max(s.X, s.Y, s.Z)
	if m <= 18 or m > 60 or not o:IsA("Model") then return m end
	local lo, hi, n = nil, nil, 0
	for _, p in o:GetDescendants() do
		if p:IsA("BasePart") and p.Transparency < 0.95 then
			n += 1
			if n > 30 then return m end
			local h = Vector3.one * p.Size.Magnitude / 2 / 1.7
			lo, hi = lo and lo:Min(p.Position - h) or p.Position - h, hi and hi:Max(p.Position + h) or p.Position + h
		end
	end
	if not lo then return m end
	s = hi - lo
	return math.min(m, math.max(s.X, s.Y, s.Z))
end
local function posOf(o) return o:IsA("Model") and o:GetBoundingBox().Position or o.Position end
local function parts(o) local t = {} if o:IsA("BasePart") then t[1] = o end for _, p in o:GetDescendants() do if p:IsA("BasePart") then t[#t + 1] = p end end return t end
local function seen(o) for _, p in parts(o) do if p.Transparency < 0.95 and p.LocalTransparencyModifier < 0.95 then return true end end return false end
local function body() local c = me.Character local h = c and c:FindFirstChildOfClass("Humanoid") return h, h and h.Health > 0 and c:FindFirstChild("HumanoidRootPart") or nil end
local function whole(o)
	local x = o:IsA("BasePart") and o or o:FindFirstAncestorWhichIsA("BasePart") or o:FindFirstAncestorWhichIsA("Model")
	while x and x.Parent and x.Parent:IsA("Model") and x.Parent ~= workspace and big(x.Parent) <= 22 do x = x.Parent end
	return x
end
local function alive(o) -- belongs to a player or a walking figure
	while o and o ~= workspace do if o:FindFirstChildOfClass("Humanoid") then return true end o = o.Parent end
	return o == nil
end
-- What is this, and how would you get it? Gives how, the whole thing, the sensor, the name and the key of its group
local function classify(o, any)
	local how, src
	if o:IsA("ProximityPrompt") then how, src = "prompt", o
	elseif o:IsA("ClickDetector") then how, src = "click", o
	elseif o:IsA("TouchTransmitter") then
		if not o.Parent then return end
		how, src = "touch", o.Parent
	elseif o:IsA("Model") or o:IsA("BasePart") then
		local p = o.Parent
		if not p then return end
		local folder = p ~= workspace and not p:IsA("Model") and #p.Name < 40 and has(p.Name, LIVE)
		if not (any or folder or has(o.Name, GOOD)) or big(o) > 18 or big(o) == 0 then return end
		if o:FindFirstChildWhichIsA("TouchTransmitter", true) or o:FindFirstChildWhichIsA("ProximityPrompt", true) or o:FindFirstChildWhichIsA("ClickDetector", true) then return end
		how, src = "near", o
	else return end
	local r = how == "near" and o or whole(o)
	if not r or alive(r) then return end
	local p, n = r.Parent, clean(r.Name)
	local live = p and p ~= workspace and not p:IsA("Model") and has(p.Name, LIVE) and true or false
	if GENERIC[n:lower()] and p and p ~= workspace then n = clean(p.Name) end
	if n == "?" and live then n = clean(p.Name) end
	return { home = live and p:GetFullName() or nil, how = how, o = r, src = src, name = n, live = live, act = how == "prompt" and o.ActionText .. " " .. o.ObjectText or "", key = how .. "|" .. n .. "|" .. (how == "prompt" and o.ActionText or "") .. (live and "|" .. p.Name or "") } -- decorations can have the same names as the real ones
end

---------------------------------------------------------------- numbers of yours that go up
local MULT = { k = 1e3, m = 1e6, b = 1e9, t = 1e12 }
local function number(s)
	s = s:gsub("<[^>]->", ""):gsub("[,%$%s%+]", ""):lower()
	local n, u = s:match("^(%d+%.?%d*)([kmbt]?)$")
	return n and tonumber(n) * (MULT[u] or 1)
end
local function numbers()
	local out, ls = {}, me:FindFirstChild("leaderstats")
	if ls then for _, v in ls:GetDescendants() do if v:IsA("NumberValue") or v:IsA("IntValue") then out["*" .. v.Name] = v.Value elseif v:IsA("StringValue") then out["*" .. v.Name] = number(v.Value) end end end
	for k, v in me:GetAttributes() do if type(v) == "number" then out["@" .. k] = v end end
	for _, l in me.PlayerGui:GetDescendants() do
		if l:IsA("TextLabel") and #l.Text < 18 and l.Visible then local v = number(l.Text) if v then out[l:GetFullName()] = v end end
	end
	return out
end
local noisy = {} -- numbers that change by themselves (clock, speed, FPS)
local function rose(a, b) -- the number that counts what you collected
	local best, by
	for k, v in b do
		if a[k] and v > a[k] and not noisy[k] then
			local rank = k:sub(1, 1) == "*" and 1 or k:sub(1, 1) == "@" and 2 or 3
			if not best or rank < best then best, by = rank, { v - a[k], k:match("[^%.%*@]+$") } end
		end
	end
	return by and by[1] or 0, by and by[2] or nil
end

---------------------------------------------------------------- places of the game to stay out of
local zones = {}
local function findZones(all)
	zones = {}
	local done = {}
	local function add(o)
		local b = o:IsA("BasePart") and o or o:FindFirstAncestorWhichIsA("BasePart") or o:FindFirstChildWhichIsA("BasePart", true)
		if not b or done[b] or alive(b) then return end
		done[b] = true
		local s = b.Size
		if math.max(s.X, s.Z) < 90 then zones[#zones + 1] = { cf = b.CFrame, half = s / 2 + Vector3.new(7, 8, 7), part = b } end
	end
	for i, o in all or workspace:GetDescendants() do
		if o:IsA("ProximityPrompt") then if has(o.ActionText .. " " .. o.ObjectText .. " " .. o.Name, BAD) then add(o) end
		elseif o:IsA("TouchTransmitter") then
			local b = o.Parent
			if b and (has(b.Name, PAD) or b.Parent and b.Parent ~= workspace and (has(b.Parent.Name, PAD) or has(b.Parent.Name, GAME))) and not has(b.Name, GOOD) then add(b) end
		elseif o:IsA("BasePart") and (o.Transparency > 0.9 or not o.CanCollide) and has(o.Name, PAD) then add(o) end
	end
	for _, tag in CS:GetAllTags() do
		if tag:find("Enter") or tag:find("Podium") or tag:find("Teleport") or tag:find("Shop") then for _, o in CS:GetTagged(tag) do if o:IsDescendantOf(workspace) and not tag:find("Destination") then add(o) end end end
	end
end
local function blocked(p)
	for _, z in zones do local q = z.cf:PointToObjectSpace(p) if math.abs(q.X) < z.half.X and math.abs(q.Y) < z.half.Y and math.abs(q.Z) < z.half.Z then return true end end
	for _, a in F.avoid do if (a - p).Magnitude < 28 then return true end end
	return false
end
local function crosses(a, b)
	local d = b - a
	for i = 0, d.Magnitude, 4 do if blocked(a + d.Unit * i) then return true end end
	return false
end

---------------------------------------------------------------- a window of the game opened: close it and don't come back here
local Input = game:GetService("VirtualInputManager")
local closers, known, trapped = {}, {}, nil
local function isCloser(b)
	if not b:IsA("GuiButton") then return false end
	local n, s = b.Name:lower(), b:IsA("TextButton") and b.Text:lower():gsub("%s", "") or ""
	return s == "x" or s == "✕" or s == "close" or s == "exit" or s == "back" or s == "leave" or n == "x" or n == "exit" or n == "back" or n == "leave" or n:find("close") ~= nil
end
local function shown(b)
	if b.AbsoluteSize.X < 4 then return false end
	local o, view, most = b, workspace.CurrentCamera.ViewportSize, 0
	while o and not o:IsA("LayerCollector") do if o:IsA("GuiObject") then if not o.Visible then return false end most = math.max(most, o.AbsoluteSize.X * o.AbsoluteSize.Y) end o = o.Parent end
	local c = b.AbsolutePosition + b.AbsoluteSize / 2
	return o ~= nil and o:IsA("ScreenGui") and o.Enabled and c.X > 0 and c.Y > 0 and c.X < view.X and c.Y < view.Y and most > view.X * view.Y * 0.12
end
local function guard() -- what is open now is fine, what opens later is not
	closers, known, trapped = {}, {}, nil
	for _, b in me.PlayerGui:GetDescendants() do if b:IsA("GuiButton") then if isCloser(b) then closers[#closers + 1] = b known[b] = shown(b) end end end
end
local guiAdded = me.PlayerGui.DescendantAdded:Connect(function(b) if b:IsA("GuiButton") and #closers > 0 then task.defer(function() if b.Parent and isCloser(b) then closers[#closers + 1] = b end end) end end)
local function lookForWindow()
	for _, b in closers do if b.Parent then local s = shown(b) if s and not known[b] then trapped = b return end known[b] = s end end
end
local function robux() return act and act.clicks and act.clicks.robux() end

---------------------------------------------------------------- moving
local goal, pace, pulled = nil, 90, 0
local function inCar(h) -- skates, a sled or a pet are fine, a car is not
	local s = h.SeatPart
	if not s then return false end
	local m = s:FindFirstAncestorWhichIsA("Model")
	return m ~= nil and not me.Character:IsAncestorOf(s) and big(m) > 11
end
F.inCar = inCar
local function userMoves() if UIS:GetFocusedTextBox() then return false end for _, k in { "W", "A", "S", "D" } do if UIS:IsKeyDown(Enum.KeyCode[k]) then return true end end return false end
local lastSet, handsAt = nil, 0
local lookAt = 0
local mover = Run.Heartbeat:Connect(function(dt)
	if not goal then lastSet = nil return end
	if os.clock() - lookAt > 0.25 then
		lookAt = os.clock()
		lookForWindow()
		if robux() then F.note = "A Robux window opened, so Farm stopped" F.stop() end
	end
	if trapped then goal = nil return end
	if userMoves() then handsAt = os.clock() end
	if os.clock() - handsAt < 1.5 then lastSet = nil return end -- you move yourself: Farm waits
	local h, r = body()
	if not r or inCar(h) then lastSet = nil return end
	if lastSet and (r.Position - lastSet).Magnitude > 200 then F.avoid[#F.avoid + 1] = lastSet goal = nil lastSet = nil trapped = true return end -- the game sent you somewhere else
	if lastSet and (r.Position - lastSet).Magnitude > math.max(12, pace * dt * 3) then pulled += 1 end -- the game put you back
	local d = goal - r.Position
	local step = d.Magnitude > 0.05 and d.Unit * math.min(d.Magnitude, pace * dt) or Vector3.zero
	r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
	r.CFrame = CFrame.new(r.Position + step) * r.CFrame.Rotation
	lastSet = r.Position
end)
local going = false
-- Out of the window by its own X. Nothing else in it is ever pressed
local function escape()
	local b, _, r = trapped, body()
	trapped, goal = nil, nil
	if r and b ~= true then F.avoid[#F.avoid + 1] = r.Position end
	F.log[#F.log + 1] = b == true and "sent somewhere else, avoided" or "a window opened (" .. b.Name .. "), closed it"
	if b == true then return true end
	for _ = 1, 3 do
		if not b.Parent or not shown(b) then return true end
		if robux() then return false end
		local g = b:FindFirstAncestorWhichIsA("ScreenGui")
		local at = b.AbsolutePosition + b.AbsoluteSize / 2 + (g and g.IgnoreGuiInset and Vector2.zero or game:GetService("GuiService"):GetGuiInset())
		Input:SendMouseMoveEvent(at.X, at.Y, game) task.wait(0.08)
		Input:SendMouseButtonEvent(at.X, at.Y, 0, true, game, 0) task.wait(0.08)
		Input:SendMouseButtonEvent(at.X, at.Y, 0, false, game, 0) task.wait(0.8)
	end
	if not shown(b) then return true end
	F.note = "A window of the game is open. Close it, then start again"
	F.stop()
	return false
end
local function wait_(t) local e = os.clock() + t while os.clock() < e and going do task.wait() end return going end
local walkTo
function walkTo(at, x, again)
	goal = nil
	local h, r = body()
	if not r then return false end
	local path = Path:CreatePath({ AgentCanJump = true, AgentRadius = 2 })
	local ok = pcall(path.ComputeAsync, path, r.Position, at)
	local way = ok and path.Status == Enum.PathStatus.Success and path:GetWaypoints() or nil
	if not way then return false, "no way on foot" end
	for _, w in way do if blocked(w.Position + Vector3.new(0, 3, 0)) then return false, "a shop or job is in the way" end end
	for i = 2, #way do
		local w, t0 = way[i], os.clock()
		if w.Action == Enum.PathWaypointAction.Jump then h.Jump = true end
		repeat
			h:MoveTo(w.Position)
			task.wait(0.05)
			if not going or not r.Parent or h.Health <= 0 then return false end
			lookForWindow()
			if trapped then return false, "a window opened" end
			if x and not x.o:IsDescendantOf(workspace) then return true end
			if os.clock() - t0 > 1.2 then h.Jump = true end
			if os.clock() - t0 > 2.5 then -- another way from here, twice
				if (again or 0) >= 2 then return false, "stuck" end
				h:MoveTo(r.Position - r.CFrame.LookVector * 5) h.Jump = true
				task.wait(0.5)
				return walkTo(at, x, (again or 0) + 1)
			end
		until ((w.Position - r.Position) * Vector3.new(1, 0, 1)).Magnitude < 3
	end
	return true
end
local function line(at, x)
	local h, r = body()
	if not r then return false end
	pulled, pace = 0, F.move == "Auto" and F.safeSpeed or F.speed
	local t0, far = os.clock(), (at - r.Position).Magnitude
	goal = at
	while going do
		task.wait()
		h, r = body()
		if not r then goal = nil return false, "died" end
		if (r.Position - at).Magnitude < 2 then return true end
		if x and not x.o:IsDescendantOf(workspace) then return true end
		if trapped then return false, "a window opened" end
		if pulled >= 3 then goal = nil return false, "pulled back" end
		if os.clock() - handsAt < 1.5 then t0 += task.wait() end
		if os.clock() - t0 > far / pace * 2 + 4 then return false, "too slow" end
	end
	goal = nil
	return false
end
local flyTo
local ride -- you sit on something small that collecting may need, like skates. It holds the names of the ground where it works
local under = RaycastParams.new()
local function floorAt(p, deep) -- the first solid ground below, not a player or a pet
	local skipped = { me.Character }
	local h = body()
	local seat = h and h.SeatPart
	skipped[2] = seat and seat:FindFirstAncestorWhichIsA("Model") or nil
	for _ = 1, 10 do
		under.FilterDescendantsInstances = skipped
		local hit = workspace:Raycast(p, Vector3.new(0, -(deep or 60), 0), under)
		if not hit then return nil end
		local m = hit.Instance:FindFirstAncestorWhichIsA("Model")
		if (hit.Instance.CanCollide or ride and ride[hit.Instance.Name]) and not (m and m:FindFirstChildWhichIsA("Humanoid")) then return hit end
		skipped[#skipped + 1] = hit.Instance
	end
	return nil
end
local rideAt, rideLost = nil, 0 -- the last place where it worked
local function rideHere(new)
	local h, r = body()
	if new then ride, rideAt, rideLost = h and h.SeatPart and {} or nil, nil, 0 end
	if not ride or not h or not h.SeatPart then return end
	local hit = floorAt(r.Position, 12)
	if hit then ride[hit.Instance.Name] = true rideAt, rideLost = hit.Position, 0 end
end
-- The ride is gone: back to where it worked, and wait until the game gives it again. False when it does not come
local function rideBack()
	local h = body()
	if not ride or not h or h.SeatPart then return true end
	rideLost += 1
	if rideLost > 4 then return false end
	F.log[#F.log + 1] = "ride lost, back to where it works"
	if rideAt then flyTo(rideAt + Vector3.new(0, 4, 0)) end
	goal = nil
	local e = os.clock() + 4
	repeat task.wait(0.1) h = body() until not going or os.clock() > e or h and h.SeatPart
	return true
end
-- Skates come off over snow. Returns how high to fly so that no other ground is close below, or nothing when the way is fine
local function rideTop(from, at)
	local n, high, other = math.clamp(math.ceil((at - from).Magnitude / 4), 1, 60), math.max(from.Y, at.Y), false
	for i = 0, n do
		local p = from:Lerp(at, i / n)
		local hit = floorAt(Vector3.new(p.X, high + 12, p.Z), 80)
		if hit then
			high = math.max(high, hit.Position.Y)
			if not ride[hit.Instance.Name] then other = true end
		end
	end
	return other and high + 18 or nil
end
-- Long ways and ways past a shop go high over the map, then straight down
function flyTo(at, x)
	local _, r = body()
	if not r then return false end
	local from = r.Position
	local top = ride and rideTop(from, at)
	if crosses(from, at) or not ride and (at - from).Magnitude > 60 then top = math.max(from.Y, at.Y) + 45 end
	if top then
		local ok, why = line(Vector3.new(from.X, top, from.Z), x)
		if ok then ok, why = line(Vector3.new(at.X, top, at.Z), x) end
		if not ok then return ok, why end
	end
	return line(at, x)
end
local function jumpTo(at)
	local h, r = body()
	if not r then return false end
	goal = nil
	if workspace.StreamingEnabled and (at - r.Position).Magnitude > 200 then pcall(me.RequestStreamAroundAsync, me, at, 3) end
	if not r.Parent then return false end
	r.AssemblyLinearVelocity = Vector3.zero
	r.CFrame = CFrame.new(at) * r.CFrame.Rotation
	lastSet = nil -- its own jump is not the game pulling you back
	pulled, pace, goal = 0, 200, at
	task.wait(0.25)
	if (r.Position - at).Magnitude > 15 or pulled > 0 then goal = nil return false, "pulled back" end
	return true
end
-- Auto starts flying, gets slower when the game pulls you back, and walks when nothing else is left
F.safeSpeed = 90
local function go(at, x)
	if F.move == "Walk" then return walkTo(at, x) end
	if F.move == "Instant" then
		local ok, why = jumpTo(at)
		if ok or why ~= "pulled back" then return ok, why end
		F.note = "The game stops jumps, so Farm flies"
		return flyTo(at, x)
	end
	if F.move == "Auto" and F.walkOnly then return walkTo(at, x) end
	local ok, why = flyTo(at, x)
	if why == "pulled back" and F.move == "Auto" then
		if F.safeSpeed > 25 then F.safeSpeed = math.max(24, F.safeSpeed * 0.6) F.note = "The game pulled you back, so Farm flies slower" return go(at, x) end
		F.walkOnly = true
		F.note = "The game stops flying, so Farm walks"
		return walkTo(at, x)
	end
	return ok, why
end

---------------------------------------------------------------- collecting one thing, and checking that it worked
local function gone(x)
	if not x.o:IsDescendantOf(workspace) or not x.src:IsDescendantOf(workspace) then return true end
	if x.how == "prompt" and x.src.Enabled == false then return true end
	if x.how == "touch" and x.wasTouch and not x.src:FindFirstChildWhichIsA("TouchTransmitter") then return true end
	if x.solid and not seen(x.o) then return true end
	return (posOf(x.o) - x.at).Magnitude > 40
end
local WAYS = { touch = { "stand", "touch", "lower", "wiggle" }, prompt = { "prompt", "hold", "closer" }, click = { "click", "closer" }, near = { "stand", "lower", "wiggle" } }
local function pull(x, r, way) -- one try of one way
	if x.how == "prompt" then
		if way == "prompt" and fireproximityprompt then pcall(fireproximityprompt, x.src)
		else
			local e = os.clock() + x.src.HoldDuration + 0.15
			pcall(x.src.InputHoldBegin, x.src)
			while os.clock() < e and going do task.wait() end
			pcall(x.src.InputHoldEnd, x.src)
		end
	elseif x.how == "click" then if fireclickdetector then pcall(fireclickdetector, x.src) end
	elseif way == "touch" and firetouchinterest then pcall(firetouchinterest, r, x.src, 0) task.wait() pcall(firetouchinterest, r, x.src, 1) end
end
local function collect(x, G)
	x.at, x.solid, x.wasTouch = posOf(x.o), seen(x.o), x.how == "touch"
	if x.how == "prompt" and not x.src.Enabled or not x.solid and x.how == "near" then return false, "not there now" end
	if not G.mine and blocked(x.at) then return false, "in a place of the game" end
	local reach = x.how == "prompt" and math.max(2, math.min(x.src.MaxActivationDistance * 0.5, 6)) or 0
	local start = numbers()
	local ok, why = go(x.at + Vector3.new(0, 1.5 + reach * 0.5, 0), x)
	if not ok then return false, why or "stopped" end
	local before, ways = numbers(), table.clone(WAYS[x.how])
	for k, v in start do if k:match("^[%*@]") then before[k] = v end end -- it can be collected on arrival; labels like a speed change on the way
	if G.way then table.insert(ways, 1, G.way) elseif x.how == "near" and (G.score or 9) < 6 then ways = { "stand", "lower" } end
	for _, way in ways do
		local e = os.clock() + 1.1
		repeat
			local _, r = body()
			if not r or not going then return false, "stopped" end
			if trapped then return false, "a window opened" end
			if x.o:IsDescendantOf(workspace) and goal then
				local p = posOf(x.o)
				goal = p + (way == "lower" and Vector3.new(0, -1, 0) or way == "wiggle" and Vector3.new(math.sin(os.clock() * 7) * 3, 0.5, math.cos(os.clock() * 7) * 3) or way == "closer" and Vector3.new(0, 0.5, 0) or Vector3.new(0, 1.2 + reach * 0.5, 0))
			end
			if not goal and x.how ~= "click" and x.o:IsDescendantOf(workspace) then -- on foot: right up to it, and jump when it hangs higher
				local h, p = body(), posOf(x.o)
				h:MoveTo(p)
				if p.Y - r.Position.Y > 2.5 then h.Jump = true end
			end
			pull(x, r, way)
			task.wait(0.05)
			if gone(x) then
				task.wait(G.worth and 0.1 or 0.5)
				G.way = way
				local by, what = rose(before, numbers())
				return true, by, what, way
			end
		until os.clock() > e
		-- It stays, but your number went up. Money can also come by itself, so it must happen again here and not happen away from it
		local by, what = rose(before, numbers())
		if by > 0 and G.stays then return true, by, what, way end
		if by > 0 and G.stays == nil and x.how ~= "near" then -- without a sensor there is no proof that it was this thing
			local again, away = 0, 0
			for turn = 1, 2 do
				local n0, t0 = numbers(), os.clock()
				while os.clock() - t0 < 1.6 and going do local _, r = body() if not r then return false, "died" end pull(x, r, way) task.wait(0.05) end
				again += select(2, rose(n0, numbers())) == what and 1 or 0
				local spot = goal
				goal = x.at + Vector3.new(0, 25, 0)
				wait_(0.6) n0 = numbers() wait_(1.6)
				away += rose(n0, numbers()) > 0 and 1 or 0
				goal = spot
				wait_(0.5)
			end
			G.stays = again == 2 and away == 0
			if G.stays then G.way = way return true, by, what, way end
		end
	end
	return false, "nothing happened"
end

---------------------------------------------------------------- the scan
local codes -- names in the game's own code
local function evidence(G)
	if not codes then
		codes = {}
		for _, o in game:GetService("ReplicatedStorage"):GetDescendants() do if o:IsA("RemoteEvent") or o:IsA("RemoteFunction") or o:IsA("ModuleScript") then codes[#codes + 1] = o.Name:lower() end end
	end
	local w = G.name:lower():gsub("[^%a]", ""):gsub("s$", "")
	if #w < 4 then return false end
	local g = has(G.name, GOOD) -- "Gingerbread Rig": the game's code speaks of a gingerbread pickup
	if g and #g > 4 and #G.list > 2 and not has(G.path, DECOR) then for _, c in codes do if c:find(g, 1, true) and has(c:gsub(g, " ", 1), TAKE) then return true end end end
	for _, c in codes do if c:find(w, 1, true) and has(c:gsub(w, " ", 1), TAKE) then return true end end
	return false
end
local function gather(look, any)
	local G, taken, i = {}, {}, 0
	local all = workspace:GetDescendants()
	for pass = 1, 2 do -- things with a sensor first
		for _, o in all do
			i += 1
			if i % 2500 == 0 then task.wait() end
			local sensor = o:IsA("ProximityPrompt") or o:IsA("ClickDetector") or o:IsA("TouchTransmitter")
			if sensor == (pass == 1) and o.Parent then
				local x = classify(o, any and any[o])
				if x and not taken[x.o] then
					taken[x.o] = true
					local g = G[x.key]
					if not g then g = { home = x.home, key = x.key, how = x.how, name = x.name, act = x.act, live = x.live, path = x.o.Parent and x.o.Parent:GetFullName() or "", list = {} } G[x.key] = g end
					g.list[#g.list + 1] = x
				end
			end
		end
	end
	return G
end
local function judge(g, w)
	local s, why = 0, {}
	local function pt(n, t) s += n why[#why + 1] = (n > 0 and "+" or "") .. n .. " " .. t end
	local good, verb = has(g.name, GOOD), has(g.act, VERB)
	local sign = w.came[g.key] or w.taken[g.key]
	if good then pt(3, good) end
	if verb then pt(3, verb) end
	if g.live then pt(3, "own folder") end
	if w.came[g.key] then pt(3, "new ones appear") end
	if w.taken[g.key] then pt(5, "another player took one") elseif w.left[g.key] then pt(2, "they disappear") end
	if w.moves[g.key] then pt(2, "it spins") end
	local code = (good or g.live) and evidence(g)
	if code then pt(3, "game code") end
	local part = has(g.path, GAME) or has(g.name, GAME)
	if part then pt(-9, "part of the game: " .. part) end
	local bad = has(g.name .. " " .. g.act .. " " .. (g.live and g.path or ""), BAD)
	if bad then pt(-7, "not for collecting") end
	local d = has(g.path, DECOR) if d then pt(-3, "decoration") end
	local n, m = #g.list, big(g.list[1].o)
	if n >= 20 then pt(2, "many") elseif n >= 4 then pt(1, "some") end
	if m > 20 then pt(-4, "big") elseif m < 8 then pt(1, "small") end
	if n > 1 then
		local lo, hi = posOf(g.list[1].o), posOf(g.list[1].o)
		for _, x in g.list do local p = posOf(x.o) lo, hi = lo:Min(p), hi:Max(p) end
		if (hi - lo).Magnitude / n > 15 then pt(1, "spread out") end
	end
	if g.how == "near" then pt(-1, "no sensor") end
	-- Only with real signs does Farm go and try it. A nice name alone is not enough
	local there = g.how ~= "near"
	for _, x in g.list do if there then break end there = seen(x.o) end
	g.sure = there and not part and not bad and (g.live or (good and (code or sign)) or (g.how ~= "near" and (good or verb and g.how == "prompt") and n >= 2 and not d)) and true or false
	g.n, g.score, g.why = n, s, table.concat(why, ", ")
end
-- Everything that can be collected here. try = also prove the best ones by collecting one of each
function F.scan(opt)
	opt = opt or {}
	F.state, F.note, going = "looking", nil, true
	local w = { came = {}, left = {}, taken = {}, moves = {} }
	local info, any = {}, {}
	local G = gather()
	for _, g in G do for _, x in g.list do info[x.o] = x end end
	local a = workspace.DescendantAdded:Connect(function(o) task.defer(function()
		if not o.Parent then return end
		local x = classify(o)
		local _, r = body()
		if x and r and (posOf(x.o) - r.Position).Magnitude < 220 then w.came[x.key] = true end
	end) end)
	local b = workspace.DescendantRemoving:Connect(function(o)
		local x = info[o]
		if not x then return end
		local ok, p = pcall(posOf, o)
		local _, r = body()
		if not ok or not r or (p - r.Position).Magnitude > 220 then return end -- far away it may only be unloaded
		w.left[x.key] = true
		for _, q in Pl:GetPlayers() do local c = q ~= me and q.Character if c and (c:GetPivot().Position - p).Magnitude < 14 then w.taken[x.key] = true end end
	end)
	local n0, turn = numbers(), {}
	for k, g in G do local x = g.list[1] pcall(function() turn[k] = { x.o, x.o:GetPivot() } end) end
	local e = os.clock() + (opt.watch or 3)
	while os.clock() < e and going do task.wait(0.5) local n1 = numbers() for k, v in n1 do if n0[k] and v ~= n0[k] then noisy[k] = true end end n0 = n1 end
	for k, t in turn do pcall(function() if t[1].Parent and t[1]:GetPivot() ~= t[2] then w.moves[k] = true end end) end
	a:Disconnect() b:Disconnect()
	local out = {}
	local first = G
	G = gather()
	for k, g in first do if not G[k] then local l = {} for _, x in g.list do if x.o:IsDescendantOf(workspace) then l[#l + 1] = x end end if #l > 0 then g.list = l G[k] = g end end end
	findZones()
	for _, g in G do judge(g, w) if g.score >= 3 and g.sure and not F.no[g.key] then out[#out + 1] = g end end
	table.sort(out, function(p, q) return p.score == q.score and p.n > q.n or p.score > q.score end)
	F.maybe = out
	F.state = "idle"
	if opt.try ~= false then F.prove(opt.max or 6) end
	going = false
	F.save()
	return F.groups
end
local function near(list)
	local _, r = body()
	local at = r and r.Position or Vector3.zero
	table.sort(list, function(p, q) return (p.far or 0) < (q.far or 0) end)
	for _, x in list do pcall(function() x.far = (posOf(x.o) - at).Magnitude end) end
	table.sort(list, function(p, q) return (p.far or 1e9) < (q.far or 1e9) end)
	return list
end
local down = RaycastParams.new()
local function ground(p) -- a place to stand below p: solid, no water, not a shop or a job
	local hit = workspace:Raycast(p, Vector3.new(0, -500, 0), down)
	local at = hit and hit.Material ~= Enum.Material.Water and hit.Instance.CanCollide and not has(hit.Instance.Name, WET) and hit.Normal.Y > 0.7 and hit.Position + Vector3.new(0, 3.2, 0)
	return at and not blocked(at) and at or nil
end
local function land(home) -- on the ground right below, else the nearest good ground, else back where you started
	local _, r = body()
	if not r then goal = nil return end
	down.FilterDescendantsInstances = { me.Character }
	local on_ = ground(r.Position)
	for far = 25, 150, 25 do
		if on_ then break end
		for a = 0, 7 do
			local p = r.Position + Vector3.new(math.cos(a * math.pi / 4), 0, math.sin(a * math.pi / 4)) * far
			on_ = ground(p)
			if on_ then break end
		end
	end
	local h = body()
	local wasGoing = going
	going = true
	if not on_ then flyTo(home.Position)
	else
		if ((on_ - r.Position) * Vector3.new(1, 0, 1)).Magnitude > 5 then line(Vector3.new(on_.X, math.max(r.Position.Y, on_.Y + 20), on_.Z)) end
		line(on_)
	end
	going = wasGoing
	goal = nil
	_, r = body()
	if r then r.AssemblyLinearVelocity = Vector3.zero end
	if h then h:ChangeState(Enum.HumanoidStateType.GettingUp) end
end
local function finish(home) -- on skates: down where they work, else on the ground
	local was = going
	going = true
	local _, r = body()
	local hit = ride and r and floorAt(r.Position, 60)
	local at = hit and ride[hit.Instance.Name] and hit.Position or rideAt
	if ride and at then flyTo(at + Vector3.new(0, 3.5, 0)) goal = nil else land(home) end
	going = was
end
-- The group in the list, with a name people can read
local function label(n)
	n = plain((n:gsub("[_%-%./]+", " "))):gsub("%d+", " "):gsub("^%u%u?%u? (%u%l)", "%1"):gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
	return n == "" and "Item" or n:sub(1, 1):upper() .. n:sub(2, 28)
end
local function known_(key) for i, g in F.groups do if g.key == key then return g, i end end end
local function put(g)
	local old = known_(g.key)
	if old then old.n = g.n return old end
	g.label = label(g.name)
	g.on = true
	F.groups[#F.groups + 1] = g
	F.changed = os.clock()
	return g
end
F.has = known_
function F.prove(max)
	local _, r = body()
	if not r then return end
	local home = r.CFrame
	F.state, going = "trying", true
	guard()
	rideHere(true)
	local good = {} -- folders where one thing worked: the rest in there is the same kind
	for i, g in F.maybe do
		local ok = false
		if not going then break end
		if known_(g.key) then put(g) good[g.home or 0] = g.home and true or nil continue end
		if g.home and good[g.home] then put(g) continue end
		max -= 1
		if max < 0 then break end
		near(g.list)
		for j = 1, math.min(g.score < 6 and g.how == "near" and 1 or 2, #g.list) do -- weak ones get one short try
			local x = g.list[j]
			if (x.far or 0) > 1500 then break end
			rideBack()
			local yes, by, what, way = collect(x, g)
			rideHere()
			if trapped then escape() end
			F.log[#F.log + 1] = g.name .. " (" .. g.how .. "): " .. (yes and "works, " .. way .. (by > 0 and ", +" .. by .. " " .. tostring(what) or "") or tostring(by))
			if yes then ok = true learn(g, by) g.what = what break end
		end
		if ok then put(g) if g.home then good[g.home] = true end end
	end
	for _, g in F.maybe do if g.home and good[g.home] then put(g) end end
	finish(home)
	F.state = "idle"
end
function F.remove(key) local g, i = known_(key) if g then table.remove(F.groups, i) F.no[key] = true F.changed = os.clock() F.save() end end

---------------------------------------------------------------- memory of this game
local spots = {} -- where things were, and how long they take to come back
local function place(x) return x.home or x.key end
local function spotOf(key, p) for _, s in spots[key] or {} do if (s.at - p).Magnitude < 8 then return s end end end
local function saw(key, p)
	local s = spotOf(key, p)
	if not s then spots[key] = spots[key] or {} if #spots[key] > 400 then return {} end s = { at = p } table.insert(spots[key], s)
	elseif s.took then local b = os.clock() - s.took s.took = nil if b > 2 then s.back = math.min(s.back or 1e9, b) end end
	return s
end
function F.save()
	local t = { groups = {}, spots = {}, no = F.no, avoid = {} }
	for i, a in F.avoid do if i <= 60 then t.avoid[i] = { math.round(a.X), math.round(a.Y), math.round(a.Z) } end end
	for _, g in F.groups do t.groups[#t.groups + 1] = { key = g.key, how = g.how, name = g.name, way = g.way, worth = g.worth, what = g.what, stays = g.stays, home = g.home, label = g.label, on = g.on, mine = g.mine } end
	for k, l in spots do local o = {} for _, s in l do o[#o + 1] = { math.round(s.at.X), math.round(s.at.Y), math.round(s.at.Z), s.back and math.round(s.back) } end t.spots[k] = o end
	pcall(function() writefile(FILE, Http:JSONEncode(t)) end)
end
function F.load()
	local ok, t = pcall(function() return Http:JSONDecode(readfile(FILE)) end)
	if not ok or type(t) ~= "table" then return end
	for _, g in t.groups or {} do g.list = {} g.label = g.label or label(g.name) if g.on == nil then g.on = true end F.groups[#F.groups + 1] = g end
	F.no = type(t.no) == "table" and t.no or {}
	for _, a in t.avoid or {} do F.avoid[#F.avoid + 1] = Vector3.new(a[1], a[2], a[3]) end
	for k, l in t.spots or {} do spots[k] = {} for _, s in l do table.insert(spots[k], { at = Vector3.new(s[1], s[2], s[3]), back = s[4] }) end end
end

---------------------------------------------------------------- the farm
function F.stop() going = false goal = nil end
function F.start(want) -- want = list of group keys, or nil for all that were proven
	if going then return end
	local mine = {}
	for _, g in F.groups do if want and table.find(want, g.key) or not want and g.on then mine[g.key] = g end end
	if not next(mine) then return false end
	local _, r = body()
	if not r then return end
	local home, live, skip, kin, where = r.CFrame, {}, {}, {}, {}
	for _, g in mine do where[place(g)] = true if g.home then kin[g.home] = true end end
	local function ours(x) -- another kind from the same spawner joins by itself, unless you deleted or switched it off
		if mine[x.key] then return true end
		if want or not x.home or not kin[x.home] or F.no[x.key] or known_(x.key) or has(x.name, BAD) then return false end
		mine[x.key] = put({ key = x.key, how = x.how, name = x.name, act = x.act, home = x.home, list = {}, n = 1 })
		return true
	end
	guard()
	findZones()
	local zonesAt = os.clock()
	rideHere(true)
	going, F.state, F.got, F.since, F.missed = true, "farming", 0, os.clock(), 0
	local function add(o) local x = classify(o) if x and not live[x.o] and ours(x) then live[x.o] = x saw(place(x), posOf(x.o)) end end
	for _, g in gather() do if ours(g.list[1]) then for _, x in g.list do live[x.o] = x saw(place(x), posOf(x.o)) end end end
	local function all_() for _, g in gather() do if ours(g.list[1]) then for _, x in g.list do if not live[x.o] then live[x.o] = x saw(place(x), posOf(x.o)) end end end end end
	-- Things load in empty and fill up a moment later, so look twice
	local c = workspace.DescendantAdded:Connect(function(o)
		task.defer(function() if o.Parent then pcall(add, o) end end)
		if o:IsA("Model") or o:IsA("BasePart") then task.delay(0.7, function() if going and o.Parent and not live[o] then pcall(add, o) end end) end
	end)
	local looked, sweepAt = {}, os.clock()
	while going do
		local hh, rr = body()
		local fast = hh and (F.move == "Walk" or F.move == "Auto" and F.walkOnly) and math.max(hh.WalkSpeed, 8) or math.max(F.safeSpeed, 20)
		if not rr then F.state = "waiting" task.wait(0.5) continue end
		if trapped and not escape() then break end
		if ride and not body().SeatPart then
			F.state = "waiting"
			if not rideBack() then F.note = "Get your ride back, then start again" break end
			continue
		end
		if os.clock() - zonesAt > 20 then zonesAt = os.clock() findZones() end -- the map loads around you
		-- the best next thing: most worth for the time it takes to get there
		local best, top, count = nil, -1, 0
		for o, x in live do
			if not o:IsDescendantOf(workspace) or not x.src:IsDescendantOf(workspace) then live[o] = nil
			elseif (skip[o] or 0) < os.clock() then
				local ok, p = pcall(posOf, o)
				if ok and (mine[x.key].mine or not blocked(p)) and not (x.how == "prompt" and not x.src.Enabled) and seen(o) then
					count += 1
					local v = (mine[x.key].worth or 0) + 1
					local score = math.min(v, 1000) ^ 0.5 / (0.6 + (p - rr.Position).Magnitude / fast)
					if score > top then best, top = x, score end
				end
			end
		end
		F.left = count
		if best then
			F.state = "farming"
			local g = mine[best.key]
			local yes, by = collect(best, g)
			if yes then
				F.got += 1
				rideHere()
				learn(g, by)
				local s = saw(place(best), best.at) s.took = os.clock()
				skip[best.o] = os.clock() + (g.stays and (s.back or 5) or 2)
				if gone(best) and not best.o:IsDescendantOf(workspace) then live[best.o] = nil end
			elseif going and by ~= "died" and by ~= "stopped" and not trapped then
				F.missed += 1
				best.fails = (best.fails or 0) + 1
				skip[best.o] = os.clock() + 20 * best.fails ^ 2 -- a bad one: later again, then ever more rarely
				F.log[#F.log + 1] = "skipped " .. best.name .. ": " .. tostring(by)
			end
		else -- nothing here: go where something comes back first
			F.state = "waiting"
			local spot, least = nil, 1e9
			for k in where do for _, s in spots[k] or {} do
				local due = s.took and s.back and math.max(0, s.back - (os.clock() - s.took)) or s.took and 30 or 0
				local cost = due + (s.at - rr.Position).Magnitude / fast + (looked[s] and math.max(0, 45 - (os.clock() - looked[s])) or 0)
				if cost < least then spot, least = s, cost end
			end end
			if spot and not blocked(spot.at) and (spot.at - rr.Position).Magnitude > 60 then looked[spot] = os.clock() go(spot.at + Vector3.new(0, 4, 0)) else if spot then looked[spot] = os.clock() end end
			local e = os.clock() + 0.7
			while going and os.clock() < e and not trapped do task.wait(0.1) lookForWindow() end
			if os.clock() - sweepAt > 8 then all_() sweepAt = os.clock() end
		end
	end
	c:Disconnect()
	going = true
	finish(home)
	going, ride = false, nil
	F.state = "idle"
	F.save()
end
function F.paused() return os.clock() - handsAt < 1.5 and goal ~= nil end
function F.rate() return F.since and F.got / math.max(os.clock() - F.since, 1) * 3600 or 0 end

---------------------------------------------------------------- learning: collect something yourself once, and it is saved for this game
F.learn = true
local watched, lastNum = {}, nil
local function mineNow(x, before)
	if going or not F.learn or os.clock() < (F.testing or 0) or F.has(x.key) and not F.no[x.key] then return end
	if has(x.name .. " " .. x.act, BAD) or has(x.o.Name, GAME) then return end
	local by, what = rose(before, numbers())
	local g = { key = x.key, how = x.how, name = x.name, act = x.act, home = x.home, list = {}, n = 0, mine = true, what = what }
	learn(g, by)
	F.no[x.key] = nil
	put(g)
	saw(place(x), x.at)
	F.save()
	if F.saved then F.saved(g) end
end
local function closest(p) -- you, and nobody else, are next to it
	local _, r = body()
	if not r or (r.Position - p).Magnitude > 13 then return false end
	for _, q in Pl:GetPlayers() do local c = q ~= me and q.Character if c and (c:GetPivot().Position - p).Magnitude < (r.Position - p).Magnitude then return false end end
	return true
end
local eyes = { -- things near you, looked at twice a second, so it is known what they were before they went
	workspace.DescendantRemoving:Connect(function(o)
		local w = watched[o]
		if not w or going then return end
		watched[o] = nil
		if w.since < os.clock() - 0.4 and closest(w.x.at) then local n = lastNum or {} task.delay(0.6, mineNow, w.x, n) end
	end),
	game:GetService("ProximityPromptService").PromptTriggered:Connect(function(q, who)
		if who and who ~= me or going then return end
		local x = classify(q)
		if not x then return end
		local n = numbers()
		x.at, x.solid = posOf(x.o), seen(x.o)
		task.delay(0.8, function() if gone(x) then mineNow(x, n) end end)
	end),
}
local around, watching = OverlapParams.new(), true
around.MaxParts = 60
task.spawn(function()
	while watching do
		task.wait(0.3)
		local _, r = body()
		if not r or going or not F.learn then table.clear(watched) continue end
		around.FilterDescendantsInstances = { me.Character }
		local here, now = {}, os.clock()
		for _, p in workspace:GetPartBoundsInRadius(r.Position, 14, around) do
			local x
			for _, s in p:GetChildren() do if s:IsA("TouchTransmitter") or s:IsA("ProximityPrompt") or s:IsA("ClickDetector") then x = classify(s) if x then break end end end
			if not x then local top = whole(p) x = top and classify(top) or classify(p) end
			if x and not here[x.o] and not (F.has(x.key) and not F.no[x.key]) then
				here[x.o] = true
				x.at, x.solid, x.wasTouch = posOf(x.o), seen(x.o), x.how == "touch"
				if not watched[x.o] then watched[x.o] = { x = x, since = now } end
			end
		end
		for o, w in watched do
			if not here[o] then watched[o] = nil
			elseif w.x.solid and not seen(o) and closest(w.x.at) then watched[o] = nil mineNow(w.x, lastNum or {}) end -- it only turned invisible
		end
		if next(watched) and now - (F.numAt or 0) > 2.5 then F.numAt = now lastNum = numbers() end
	end
end)
function F.off() F.stop() watching = false mover:Disconnect() guiAdded:Disconnect() for _, c in eyes do c:Disconnect() end end
F.load()
if act then act.farm = F act.off[#act.off + 1] = F.off end

end) into = binds if not ok then warn("Zeko page z-farm.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Farm page: the list of this game, and the small bar on the screen. The work itself is in z-farm.lua
local F, ID = act.farm, "farm"
local parts, order = act.camera.parts, act.camera.order
local function count() local n = 0 for _, g in F.groups do if g.on then n += 1 end end return n end
local function here() return S.page == "farm" and not isShut end

local function read()
	F.move, F.speed, F.learn = val(ID, 2), val(ID, 3), val(ID, 4) == "On"
	F.safeSpeed = math.min(F.safeSpeed, F.speed)
end
act.run[ID] = {
	start = function()
		if F.state ~= "idle" then return false end
		local _, r = act.player.me()
		if count() == 0 then say(#F.groups == 0 and "Nothing to farm yet. Find things, or collect one yourself." or "Pick what to farm first.") return false end
		local h = game:GetService("Players").LocalPlayer.Character
		h = h and h:FindFirstChildOfClass("Humanoid")
		if h and F.inCar(h) then say("Get out of the car first.") return false end
		F.safeSpeed, F.walkOnly, F.note = val(ID, 3), nil, nil
		read()
		task.spawn(function()
			local ok, err = pcall(F.start)
			if not ok then warn("Zeko farm: " .. tostring(err)) F.stop() F.state = "idle" end
			act.stopped(ID)
			if F.note then say(F.note .. ".") elseif F.got and F.got > 0 then say(F.got .. " collected.") end
			if here() then redraw() end
		end)
	end,
	stop = function() F.stop() end,
}
local function toggle()
	if F.state == "looking" or F.state == "trying" then return F.stop() end
	if act.active(ID) then act.halt(ID) return end
	if not isOn(ID) then S.on[ID] = true save() apply() end
	if act.begin(ID) and not isShut then shut(true) end
end
local function find()
	if F.state ~= "idle" then return say("Farm is busy.") end
	if not isOn(ID) then S.on[ID] = true save() apply() end
	read()
	local before = #F.groups
	task.spawn(function()
		local ok, err = pcall(F.scan)
		if not ok then warn("Zeko farm: " .. tostring(err)) F.stop() F.state = "idle" end
		local n = #F.groups - before
		say(n > 0 and n .. (n == 1 and " new thing found." or " new things found.") or before > 0 and "Nothing new found." or "Nothing sure found. Collect one yourself and it is saved.")
		if here() then redraw() end
	end)
	if not isShut then shut(true) end
end
F.saved = function(g) say(g.label .. " is saved to Farm.") if here() then redraw() end end

---------------------------------------------------------------- the bar on the screen
-- A bar with one button to start and stop, and what it is doing. look() gives: busy, words
function act.workbar(id, x, y, first, flip, look)
	local bar, follow = act.float(id, x, y)
	surface(bar, 0.72, "row")
	local inside = make("Frame", bar, { AutomaticSize = AUTO.X, ZIndex = 2 })
	bind(function() inside.Size = px(0, math.round(48 * L.ts)) end)
	list(inside, 6, true)
	make("UIPadding", inside, { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) })
	local lit, drawn = false, 0
	local mode = function() return lit and "acc" or "soft" end
	local b = make("TextButton", inside, { AutomaticSize = AUTO.X, LayoutOrder = 1 })
	bind(function() b.Size = px(0, math.round(36 * L.ts)) end)
	surface(b, 0.55, mode)
	local in_ = make("Frame", b, { Size = dim(0, 0, 1, 0), AutomaticSize = AUTO.X, ZIndex = 2 })
	list(in_, 7, true)
	make("UIPadding", in_, { PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 13) })
	local pic = icon(in_, D.icon.play, 16, { LayoutOrder = 1 })
	bind(function() pic.ImageColor3 = onTint(mode)() end)
	local word = text(in_, 14, "medium", onTint(mode), { Text = first, AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0), LayoutOrder = 2 })
	press(b, flip)
	local doing = text(inside, 14, "medium", "ink", { AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0), LayoutOrder = 2, Visible = false })
	make("UIPadding", doing, { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 8) })
	return function() -- each frame
		follow()
		if os.clock() - drawn < 0.15 then return end
		drawn = os.clock()
		local busy, words = look()
		if busy ~= lit then
			lit = busy
			local n = D.icon[busy and "stop" or "play"] - 1
			pic.ImageRectOffset = Vector2.new(D.cell * (n % D.across), D.cell * (n // D.across))
			runBinds()
		end
		word.Text = busy and "Stop" or first
		doing.Visible = busy
		doing.Text = words
	end
end
local step = act.workbar(ID, 0.5, 0.28, "Start farming", toggle, function()
	return F.state ~= "idle", F.state == "looking" and "Looking around" or F.state == "trying" and "Trying what works" or F.paused() and "Paused, you move" or (F.got or 0) .. " collected" .. (F.state == "waiting" and ", waiting for more" or "")
end)
local seenAt
parts[ID] = function()
	read()
	if not isOn(ID) then if act.active(ID) then act.halt(ID) end return end
	step()
	if F.changed ~= seenAt then seenAt = F.changed if here() then redraw() end end
end
order[#order + 1] = ID

---------------------------------------------------------------- the list in the menu
local sure
function special.farm(parent)
	local top = make("Frame", parent, { Size = dim(1, 0, 0, 38), LayoutOrder = nextOrder() })
	list(top, 6, true)
	chip(top, "Find things", { mode = #F.groups == 0 and "acc" or "soft", order = 1 }, find)
	if #F.groups > 0 then chip(top, F.state ~= "idle" and "Stop" or "Start farming", { mode = "acc", order = 2 }, toggle) end
	text(parent, 13, "normal", "dim", { Text = #F.groups == 0 and "Or collect something once. It is saved here for this game." or "Click to pick what to farm. Only in this game.", TextWrapped = true, Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	for _, g in F.groups do
		local row_ = make("Frame", parent, { Size = dim(1, 0, 0, 40), LayoutOrder = nextOrder() })
		local m = function() return g.on and "acc" or "soft" end
		local pick = make("TextButton", row_, { Size = dim(1, -90, 1, 0) })
		surface(pick, 0.55, m)
		text(pick, 14, "medium", onTint(m), { Text = g.label .. (g.on and "" or "  (off)"), Size = dim(1, -28, 1, 0), Position = px(14, 0), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd })
		press(pick, function() g.on = not g.on sure = nil F.save() redraw() end)
		local side = make("Frame", row_, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = dim(0, 0, 1, 0), AutomaticSize = AUTO.X })
		list(side, 6, true)
		side:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() pick.Size = dim(1, -side.AbsoluteSize.X / math.max(L.ui, 0.01) - 8, 1, 0) end)
		chip(side, sure == g and "Sure?" or "Delete", { h = 40 }, function()
			if sure ~= g then sure = g return redraw() end
			sure = nil
			F.remove(g.key)
			redraw()
		end)
	end
end

end) into = binds if not ok then warn("Zeko page z-farm2.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Macros (Controls page): remembers your keys, your clicks and the way you went, and does it again. One file for each game in Zeko/macros.
-- It follows the way instead of pressing W, so it notices when it is stuck, gets out, and remembers what helped at that place.
-- The name starts with z because it needs the car, the clicker and the floating parts of the pages before it
local Players, V, Paths = game:GetService("Players"), game:GetService("VirtualInputManager"), game:GetService("PathfindingService")
local player, Car, Clicks, FLAT, UP = Players.LocalPlayer, act.car, act.clicks, Vector3.new(1, 0, 1), Vector3.yAxis
local parts, order = act.camera.parts, act.camera.order
local ID, REC = "macros", "macrorec"
local WALK, CAR, FLY = 0, 1, 2
local FILE = ROOT .. "macros/" .. tostring(game.GameId) .. ".json"
pcall(makefolder, ROOT .. "macros")

---------------------------------------------------------------- the saved ones
-- { name, long, still, p = { { t, x, y, z, yaw, pitch, mode, lookX, lookY, lookZ } }, j = { jump times }, e = { { t, "k", key, 1 or 0 } or { t, "m", 1 or 0, x, y, button, place } }, l = { learned places } }
local M = { pick = false, list = {} }
do
	local ok, saved = pcall(function() return Http:JSONDecode(readfile(FILE)) end)
	if ok and type(saved) == "table" and type(saved.list) == "table" then
		for _, m in saved.list do
			if type(m) == "table" and type(m.name) == "string" and type(m.long) == "number" and type(m.p) == "table" and #m.p > 0 and type(m.e) == "table" and type(m.j) == "table" then
				m.l = type(m.l) == "table" and m.l or {}
				table.insert(M.list, m)
			end
		end
		M.pick = saved.pick
	end
end
local function keepFile() return pcall(function() writefile(FILE, Http:JSONEncode(M)) end) end
local function named(n) for i, m in M.list do if m.name == n then return m, i end end end
local function picked() return named(M.pick) or M.list[1] end
local naming -- the one just recorded: the bar asks for its name
local function rename(m, words)
	local to = words:gsub("^%s+", ""):gsub("%s+$", "")
	to = to:sub(1, (utf8.offset(to, 25) or #to + 1) - 1)
	if to == "" or to == m.name then return true end
	if named(to) then say("That name is taken.") return false end
	if M.pick == m.name then M.pick = to end
	m.name = to
	say(keepFile() and "Saved as " .. to .. "." or "The name could not be saved.")
	return true
end

local function me()
	local c = player.Character
	local h, r = c and c:FindFirstChildOfClass("Humanoid"), c and c:FindFirstChild("HumanoidRootPart")
	if h and r and h.Health > 0 then return h, r end
end
local function body() -- how you move now, and the part that moves
	local h, r = me()
	if not h then return end
	local c = h.SeatPart and Car.find()
	if c then return CAR, c.root, h, c end
	return act.player.flying() and FLY or WALK, r, h
end
local function menus() return Clicks.menus() end
local MOVE = { W = 1, A = 1, S = 1, D = 1, Up = 1, Down = 1, Left = 1, Right = 1, Space = 1 }
local NEVER = { Unknown = 1, Escape = 1, Slash = 1, LeftMeta = 1, RightMeta = 1, RightShift = 1, RightBracket = 1, Print = 1 }
local function keyOf(id) for i, o in feats[id].o do if o.type == "key" then return val(id, i - 1) end end end
local function own(name) -- keys of Zeko: pressing them again would switch the function off
	if NEVER[name] or name == keyOf(ID) or name == keyOf(REC) then return true end
	for id, f in feats do for i, o in f.o do if o.type == "key" and val(id, i - 1) == name and not (f.fixed and id ~= "alloff") and act.ready(id) then return true end end end
	return false
end

---------------------------------------------------------------- recording
local rec
local function r2(x) return math.round(x * 100) / 100 end
local function buttonAt(m) -- the game's own button under the mouse, by its names
	local top = player:FindFirstChildOfClass("PlayerGui")
	local ok, all = pcall(function() return top:GetGuiObjectsAtPosition(m.X, m.Y - INSET) end)
	for _, o in ok and all or {} do
		if o:IsA("GuiButton") then
			local way, up, down = {}, o, top
			while up and up ~= top do table.insert(way, 1, up.Name) up = up.Parent end
			for _, n in way do down = down and down:FindFirstChild(n) end
			return down == o and way or nil -- two with the same name: the place on the screen has to do
		end
	end
end
local function stamp(e) if rec then e[1] = r2(os.clock() - rec.from) table.insert(rec.e, e) return e end end
on(UIS.InputBegan, function(input)
	if not rec or menus() or UIS:GetFocusedTextBox() then return end -- what you type is never kept
	local kind = input.UserInputType
	if kind == Enum.UserInputType.Keyboard then
		local name = input.KeyCode.Name
		if name == "Space" and rec.mode == WALK then table.insert(rec.j, r2(os.clock() - rec.from)) end
		if own(name) and not MOVE[name] then return end
		local moves = MOVE[name] or (name == "Q" or name == "E" or name == "LeftShift") and (rec.mode == FLY or rec.mode == CAR and Car.flying() ~= nil)
		rec.down[name] = stamp({ 0, "k", name, 1, moves and 1 or nil })
	elseif kind == Enum.UserInputType.MouseButton1 then
		local now, r = os.clock(), rec
		Run.RenderStepped:Wait() -- the mouse position is one frame late
		local m, cam = UIS:GetMouseLocation(), workspace.CurrentCamera
		local way = buttonAt(m)
		if rec ~= r or Clicks.onButton(m, way) then return end
		local e = stamp({ 0, "m", 1, m.X / view.X, m.Y / view.Y, way or false })
		e[1] = r2(now - r.from)
		if not e[6] then
			local look = cam:ViewportPointToRay(m.X, m.Y)
			local hit = workspace:Raycast(look.Origin, look.Direction * 2000)
			if hit then e[7] = { r2(hit.Position.X), r2(hit.Position.Y), r2(hit.Position.Z) } end
		end
		r.down.mouse = e
	end
end)
on(UIS.InputEnded, function(input)
	if not rec then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		local now, r = os.clock(), rec
		for _ = 1, 2 do Run.RenderStepped:Wait() end -- a quick click ends before its start is written down
		local from = r.down.mouse
		if rec ~= r or not from then return end
		r.down.mouse = nil
		local m = UIS:GetMouseLocation()
		stamp({ 0, "m", 0, m.X / view.X, m.Y / view.Y })[1] = math.max(r2(now - r.from), from[1] + 0.04)
	elseif input.UserInputType == Enum.UserInputType.Keyboard then
		local e = rec.down[input.KeyCode.Name]
		if e then rec.down[input.KeyCode.Name] = nil stamp({ 0, "k", e[3], 0, e[5] }) end
	end
end)
local function sample()
	local mode, root = body()
	if not mode then return end
	rec.mode = mode
	local now, last = os.clock() - rec.from, rec.p[#rec.p]
	if last and now - last[1] < 0.1 or #rec.p > 20000 then return end
	local p, cam, look = root.Position, workspace.CurrentCamera.CFrame, root.CFrame.LookVector
	local pitch, yaw = cam:ToEulerAnglesYXZ()
	if last then
		local moved = (p - Vector3.new(last[2], last[3], last[4])).Magnitude > 0.3
		local turned = math.abs(math.atan2(math.sin(yaw - last[5]), math.cos(yaw - last[5]))) + math.abs(pitch - last[6]) > 0.03
		if not moved and not turned and mode == last[7] then return end
		if now - last[1] > 0.25 then local q = table.clone(last) q[1] = r2(now - 0.1) table.insert(rec.p, q) end -- you stood still until now
	end
	table.insert(rec.p, { r2(now), r2(p.X), r2(p.Y), r2(p.Z), r2(yaw), r2(pitch), mode, r2(look.X), r2(look.Y), r2(look.Z) })
end
local function finish(r) -- cuts off the waiting before and after, and drops what the way already does
	for name, e in r.down do table.insert(r.e, name == "mouse" and { r.long, "m", 0, e[4], e[5] } or { r.long, "k", name, 0, e[5] }) end
	table.sort(r.e, function(a, b) return a[1] < b[1] end)
	local a, still = r.p[1], true
	local at = Vector3.new(a[2], a[3], a[4])
	local first, last = r.long, 0
	for _, q in r.p do
		local far = (Vector3.new(q[2], q[3], q[4]) - at).Magnitude
		if far > 3 then still = false end
		if far > 0.3 or q[7] ~= a[7] then first, last = math.min(first, q[1]), math.max(last, q[1]) end
	end
	local e = {}
	for _, x in r.e do if still or not x[5] or x[2] == "m" then table.insert(e, x) first, last = math.min(first, x[1]), math.max(last, x[1]) end end
	for _, x in r.j do first, last = math.min(first, x), math.max(last, x) end
	if last == 0 then return end -- nothing happened
	local cut, p, j = math.max(first - 0.2, 0), {}, {}
	for i, q in r.p do
		local after = r.p[i + 1]
		if not after or after[1] > cut then q[1] = math.max(r2(q[1] - cut), 0) table.insert(p, q) end
	end
	for _, x in e do x[1] = r2(x[1] - cut) end
	for _, x in r.j do if not still then table.insert(j, r2(x - cut)) end end
	return { p = p, e = e, j = j, l = {}, still = still, long = r2(math.max(last - cut + 0.3, 0.3)) }
end
act.run[REC] = { start = function()
	if not me() then return false end
	act.halt(ID)
	naming = nil
	rec = { p = {}, e = {}, j = {}, down = {}, from = os.clock(), mode = WALK }
	sample()
end, stop = function()
	local r = rec
	rec = nil
	if not r or #r.p == 0 then return end
	r.long = r2(os.clock() - r.from)
	local m = finish(r)
	if not m then return task.defer(say, "Nothing happened, so nothing is saved.") end
	local n = 1
	while named("Macro " .. n) do n += 1 end
	m.name, M.pick = "Macro " .. n, "Macro " .. n
	table.insert(M.list, m)
	naming = m
	local ok = keepFile()
	task.defer(function() say(ok and "Saved. You can give it a name." or "The macro could not be saved.") if S.page == "controls" then redraw() end end)
end }

---------------------------------------------------------------- the way, by time
local function at(m, t) -- place, sample before, sample after, how far between them
	local p, lo, hi = m.p, 1, #m.p
	while hi - lo > 1 do local k = (lo + hi) // 2 if p[k][1] <= t then lo = k else hi = k end end
	local a, b = p[lo], p[hi]
	local k = hi == lo and 0 or math.clamp((t - a[1]) / math.max(b[1] - a[1], 1e-3), 0, 1)
	return Vector3.new(a[2], a[3], a[4]):Lerp(Vector3.new(b[2], b[3], b[4]), k), a, b, k
end
local function nearestTime(m, p, from, to) -- the moment you were closest to p
	local best, d = from, math.huge
	for t = from, to, 0.1 do local x = (at(m, t) - p).Magnitude if x < d then best, d = t, x end end
	return best, d
end

---------------------------------------------------------------- playing
local pl
local function release()
	for name in pl.held do V:SendKeyEvent(false, Enum.KeyCode[name], false, game) end
	if pl.mouse then V:SendMouseButtonEvent(pl.mouse.X, pl.mouse.Y, 0, false, game, 0) end
	pl.held, pl.mouse = {}, nil
end
local function unrig()
	if not pl.rig then return end
	local root, foot = pl.rig.root, pl.stand
	pl.rig.off()
	pl.rig, pl.stand = nil, nil
	if root.Parent and not root.Anchored then root.AssemblyLinearVelocity, root.AssemblyAngularVelocity = root.AssemblyLinearVelocity * (foot and 0 or 0.3), Vector3.zero end
	if foot then act.hold(foot, "PlatformStand", nil) if foot.Parent and foot.Health > 0 then foot:ChangeState(Enum.HumanoidStateType.GettingUp) end end
	Car.letGo()
end
local function quit(words)
	if not pl then return end
	release()
	unrig()
	local h = me()
	if h then h:Move(Vector3.zero) end
	pl = nil
	act.stopped(ID)
	keepFile() -- what it learned
	if words then task.defer(say, words) end
end
local function again() if pl.early then pl.early.ok = math.min(pl.early.ok + 1, 9) pl.early = nil end pl.t, pl.ei, pl.ji, pl.used, pl.way, pl.tried, pl.fails, pl.best, pl.back = 0, 1, 1, {}, nil, {}, 0, nil, false end
act.run[ID] = { start = function()
	local m = picked()
	if not m then say("Record a macro first.") return false end
	local mode, root = body()
	if not mode then return false end
	if not m.still and val(ID, 5) == "Walk" and (at(m, 0) - root.Position).Magnitude > 600 then say("Go closer to where the macro starts.") return false end
	act.halt(REC)
	naming = nil
	for _, id in { "autowalk", "fly", "freecam" } do act.halt(id) end
	if Car.stopRoute then Car.stopRoute() end
	if Car.stopShow then Car.stopShow() end
	Car.drop()
	pl = { m = m, loops = 0, held = {}, sent = {}, free = false, stuck = 0 }
	again()
end, stop = function() quit() end }

-- Keys and clicks. False means: wait here for a moment
local function find(way)
	local o = player:FindFirstChildOfClass("PlayerGui")
	for _, n in way do o = o and o:FindFirstChild(n) end
	if not o or not o:IsA("GuiObject") then return end
	local up = o
	while up and not up:IsA("PlayerGui") do if up:IsA("GuiObject") and not up.Visible or up:IsA("LayerCollector") and not up.Enabled then return end up = up.Parent end
	local mid = o.AbsolutePosition + o.AbsoluteSize / 2 + Vector2.new(0, INSET)
	if mid.X > 0 and mid.Y > 0 and mid.X < view.X and mid.Y < view.Y then return mid end
end
local function click(e)
	if e[3] == 0 then
		if pl.mouse then
			local m = pl.onButton and pl.mouse or Vector2.new(e[4] * view.X, e[5] * view.Y)
			V:SendMouseMoveEvent(m.X, m.Y, game)
			V:SendMouseButtonEvent(m.X, m.Y, 0, false, game, 0)
			pl.mouse = nil
		end
		return true
	end
	if not pl.aim then
		local to = Vector2.new(e[4] * view.X, e[5] * view.Y)
		if e[6] then
			to = find(e[6])
			if not to then
				pl.since = pl.since or os.clock()
				if os.clock() - pl.since < 4 then return false end
				pl.since = nil
				say("A button is not there, so it was left out.")
				return true
			end
		elseif e[7] then
			local on_, seen = workspace.CurrentCamera:WorldToViewportPoint(Vector3.new(e[7][1], e[7][2], e[7][3]))
			if seen then to = Vector2.new(on_.X, on_.Y) end
		end
		pl.since, pl.aim = nil, to
		V:SendMouseMoveEvent(to.X, to.Y, game)
		return false -- the game sees the mouse there one picture later
	end
	local to = pl.aim
	pl.aim = nil
	if Clicks.onButton(to, e[6]) then return true end -- never a button of Roblox or Zeko
	pl.mouse, pl.onButton = to, e[6] ~= false and e[6] ~= nil
	V:SendMouseButtonEvent(to.X, to.Y, 0, true, game, 0)
	return true
end
local function events()
	while true do
		local e = pl.m.e[pl.ei]
		if not e or e[1] > pl.t then return true end
		if menus() or UIS:GetFocusedTextBox() then return false end
		if Clicks.robux() then quit("A Robux window is open, so the macro stopped.") return false end
		if e[2] == "m" then if not click(e) then return false end
		elseif not own(e[3]) then
			pl.sent[e[3]] = os.clock()
			V:SendKeyEvent(e[4] == 1, Enum.KeyCode[e[3]], false, game)
			pl.held[e[3]] = e[4] == 1 or nil
		end
		pl.ei += 1
	end
end
-- Your own hands always win
local function hands()
	if UIS:GetFocusedTextBox() or menus() then return false end
	for k in MOVE do
		if UIS:IsKeyDown(Enum.KeyCode[k]) and not pl.held[k] and os.clock() - (pl.sent[k] or 0) > 0.3 and os.clock() > (pl.tapped or 0) then return true end
	end
	return false
end

---------------------------------------------------------------- stuck: ways out, and what helped at which place
local FOOT, WING = { "jump", "around", "again", "left", "right", "back" }, { "up", "left", "right", "back" }
local function spotNear(p, far, mode)
	for i, s in pl.m.l do if s.mode == mode and ((s.p and Vector3.new(s.p[1], s.p[2], s.p[3]) or p + UP * 1e4) - p).Magnitude < far then return s, i end end
end
local function begin(k, p, early) pl.way = { k = k, at = os.clock(), from = p, early = early, t = pl.t } pl.best = nil end
local function stuck(p, mode)
	local s, i = spotNear(p, mode == WALK and 6 or 30, mode)
	if s and pl.early == s and os.clock() - pl.earlyAt < 4 then -- it did not help this time
		s.bad = (s.bad or 0) + 1
		if s.bad > s.ok then table.remove(pl.m.l, i) end
		pl.early = nil
	end
	if not next(pl.tried) then pl.stuck += 1 end
	if s and not pl.tried[s.way] then return begin(s.way, p) end
	for _, k in mode == WALK and FOOT or WING do if not pl.tried[k] then return begin(k, p) end end
	pl.fails += 1
	pl.tried = {}
	if pl.fails >= 2 then return quit("The macro is stuck here, so it stopped.") end
end
local function ended(ok, mode)
	local w = pl.way
	pl.way, pl.best = nil, nil
	if w.early then return end
	if w.join then if not ok then pl.back = pl.t <= 0.01 and not pl.wasBack pl.wasBack = true if pl.back then pl.t = nearestTime(pl.m, w.from, 0, pl.m.long) else pl.tried.around = true end end return end
	if not ok then pl.tried[w.k] = true return end
	pl.tried, pl.okAt = {}, os.clock()
	if w.k == "again" then return end
	local s = spotNear(w.from, mode == WALK and 4 or 20, mode)
	if s then if s.way == w.k then s.ok = math.min(s.ok + 1, 9) else s.way, s.ok, s.bad = w.k, 1, 0 end
	elseif #pl.m.l < 80 then table.insert(pl.m.l, { p = { r2(w.from.X), r2(w.from.Y), r2(w.from.Z) }, way = w.k, ok = 1, bad = 0, mode = mode }) end
	pl.used[spotNear(w.from, 40, mode) or 0] = true
end
-- Places it knows: do what helped before it gets stuck
local function ahead(p, mode)
	if pl.early and os.clock() - pl.earlyAt > 4 then pl.early.ok = math.min(pl.early.ok + 1, 9) pl.early = nil end
	for _, s in pl.m.l do
		if s.mode == mode and s.ok > 0 and not pl.used[s] and (Vector3.new(s.p[1], s.p[2], s.p[3]) - p).Magnitude < (mode == WALK and 3 or 14) then
			pl.used[s], pl.early, pl.earlyAt = true, s, os.clock()
			return begin(s.way, p, true)
		end
	end
end
local function noGain(d, time)
	if not pl.best or d < pl.best - 0.7 then pl.best, pl.bestAt = d, os.clock() return false end
	return os.clock() - pl.bestAt > time
end

---------------------------------------------------------------- on foot
local function walk(h, r, to, look)
	local d = to - r.Position
	local f = d * FLAT
	if f.Magnitude > 0.3 then h:Move(f.Unit * math.min(f.Magnitude / 1.2, 1))
	else h:Move(look and math.abs(d.Y) > 1.5 and h:GetState() == Enum.HumanoidStateType.Climbing and look or Vector3.zero) end
end
local function around(w, h, r) -- asks Roblox for a way around. Gives back nil while it walks, then if it got there
	if not w.goal then
		w.goalT = w.join and pl.t or math.min(pl.t + (w.early and 2 or 1), pl.m.long)
		w.goal = at(pl.m, w.goalT)
		task.spawn(function()
			local path = Paths:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, AgentCanClimb = true })
			local ok = pcall(path.ComputeAsync, path, r.Position, w.goal)
			w.points, w.i = ok and path.Status == Enum.PathStatus.Success and path:GetWaypoints() or {}, 2
			w.moveAt = os.clock()
		end)
	end
	if not w.points then h:Move(Vector3.zero) if os.clock() - w.at > 6 then return false end return end
	if #w.points == 0 then return false end
	local q = w.points[w.i]
	if not q then return ((w.goal - r.Position) * FLAT).Magnitude < 5 end
	local d = (q.Position - r.Position) * FLAT
	if d.Magnitude < 1.8 then w.i, w.moveAt, w.jumped = w.i + 1, os.clock(), false return end
	if q.Action == Enum.PathWaypointAction.Jump and not w.jumped then w.jumped = true h.Jump = true end
	h:Move(d.Unit)
	if os.clock() - w.moveAt > 2.5 then return false end
end
local function onFoot(dt, h, r)
	local m, p = pl.m, r.Position
	local to, a = at(m, math.clamp(pl.t + (pl.back and -0.15 or 0.15), 0, m.long))
	local here = at(m, pl.t)
	local gap = here - p
	local off = (gap * FLAT).Magnitude + math.max(math.abs(gap.Y) - 2.5, 0)
	local w = pl.way
	if w then
		local past = os.clock() - w.at
		if w.k == "again" and not w.goal then -- a missed jump: go back to where it still went well
			pl.t = nearestTime(m, p, math.max(pl.t - 6, 0), math.max(pl.t - 0.6, 0))
			for i, x in m.j do if x >= pl.t then pl.ji = i break end end
		end
		if w.k == "around" or w.k == "again" then
			local ok = around(w, h, r)
			if ok == nil and past < (w.join and 90 or 14) then return false end
			if ok then pl.t = w.goalT if w.k == "around" then while m.j[pl.ji] and m.j[pl.ji] < pl.t do pl.ji += 1 end end end
			ended(ok == true, WALK)
			return false
		end
		local dir = (to - p) * FLAT
		dir = dir.Magnitude > 0.1 and dir.Unit or r.CFrame.LookVector * FLAT
		local side = dir:Cross(UP)
		if not w.go and (w.k ~= "back" or past > 0.5) then w.go = true h.Jump = true end
		if w.k == "left" and past < 0.7 then h:Move(-side) elseif w.k == "right" and past < 0.7 then h:Move(side) elseif w.k == "back" and past < 0.5 then h:Move(-dir) else walk(h, r, to) end
		if past > (w.k == "jump" and 0.3 or 0.9) and off < 2.6 then ended(true, WALK) elseif past > (w.k == "jump" and 0.9 or 1.5) then ended(false, WALK) end
		return w.early and w.k == "jump"
	end
	if off > 9 and not pl.back then begin("around", p) pl.way.join = true return false end -- far off: find a way there
	walk(h, r, to, Vector3.new(a[8], 0, a[10]))
	if off > 3 then if noGain(off, 0.8) then stuck(p, WALK) end return false end -- well before the clock stands still, or it would never get here
	pl.best = nil
	if not pl.back then
		while m.j[pl.ji] and m.j[pl.ji] <= pl.t do h.Jump = true pl.ji += 1 end
		ahead(p, WALK)
	end
	return true, math.clamp((3.4 - off) / 1.4, 0, 1)
end

---------------------------------------------------------------- driving and flying: pushed along the way, never into a wall
local function pushed(dt, mode, root, h, c)
	local m, p = pl.m, root.Position
	if mode == CAR and not pl.rig then pl.tapped = os.clock() + 0.6 if not Car.awake(c) then return false end end
	if pl.rig and pl.rig.root ~= root then unrig() end
	if not pl.rig then pl.rig, pl.vel = Car.rig(root), root.AssemblyLinearVelocity if mode ~= CAR then pl.stand = h end end
	if not pl.rig.go.Parent then quit("The game stopped the macro.") return false end
	if pl.stand then act.hold(h, "PlatformStand", true) elseif root.Anchored then root.Anchored = false end
	local dir = pl.back and -1 or 1
	local here, a, b, k = at(m, pl.t)
	local gap = here - p
	local off, limit = gap.Magnitude, mode == CAR and 14 or 8
	local pace = (at(m, math.clamp(pl.t + dir * 0.1, 0, m.long)) - at(m, math.clamp(pl.t - dir * 0.1, 0, m.long))) * 5 * val(ID, 4)
	local want, go = nil, true
	local w = pl.way
	if w then
		local past = os.clock() - w.at
		local on_ = pace.Magnitude > 3 and pace.Unit or gap.Magnitude > 1 and gap.Unit or root.CFrame.LookVector
		local f = Car.flat(on_)
		local side = f:Cross(UP)
		if past < 0.6 then want = w.k == "up" and UP * 28 + f * 4 or w.k == "left" and side * -26 or w.k == "right" and side * 26 or f * -26 + UP * 10
		elseif past < 1.9 then want = f * math.max(pace.Magnitude, 40)
		else
			local t = pl.back and pl.t or nearestTime(m, p, pl.t, math.min(pl.t + 5, m.long))
			local ok = t > w.t + 0.2 or off < limit
			pl.t = t
			ended(ok, mode)
		end
		go = false
	end
	if not want then
		local speed = math.clamp(1.7 - off / limit, 0, 1)
		want = gap * 5
		local most = math.max(pace.Magnitude, 60)
		if want.Magnitude > most then want = want.Unit * most end
		want += pace * speed
		if go and speed < 0.25 then go = false if noGain(off, 1) then stuck(p, mode) if not pl then return false end end else pl.best = nil if go and not pl.back then ahead(p, mode) end end
		if go then go = speed end
	end
	pl.vel = pl.vel:Lerp(want, Car.soft(dt, 14))
	pl.vel = mode == CAR and Car.clear(c, pl.vel, dt) or act.slide(root, pl.vel, dt)
	pl.rig.go.VectorVelocity = pl.vel
	local look = Vector3.new(a[8], a[9], a[10]):Lerp(Vector3.new(b[8], b[9], b[10]), k)
	if (pl.back or off > limit) and (pl.vel * FLAT).Magnitude > 6 then look = Car.flat(pl.vel) end
	if look.Magnitude > 0.1 and math.abs(look.Unit.Y) < 0.98 then
		pl.look = (pl.look or root.CFrame.LookVector):Lerp(look.Unit, Car.soft(dt, 10))
		if pl.look.Magnitude > 0.1 and math.abs(pl.look.Unit.Y) < 0.98 then pl.rig.face.CFrame = CFrame.lookAt(Vector3.zero, pl.look) end
	end
	return go ~= false, go
end

---------------------------------------------------------------- one step of time
local function put_(mode, root, h, c) -- the way back by teleport
	local to, a = at(pl.m, 0)
	local cf = CFrame.lookAt(to, to + Car.flat(Vector3.new(a[8], 0, a[10])))
	if mode == CAR then Car.put(c, cf) else act.travel(cf) end
end
local function tick_(dt, mode, root, h, c)
	local m = pl.m
	if pl.rest then
		if mode == WALK then h:Move(Vector3.zero) elseif pl.rig then pl.rig.go.VectorVelocity = Vector3.zero end
		if os.clock() < pl.rest then return end
		pl.rest = nil
	end
	local go, k = true, 1
	if not m.still then
		local _, a = at(m, pl.t)
		if a[7] == CAR and mode ~= CAR or a[7] ~= CAR and mode == CAR then -- it was in a car here, or on foot
			unrig()
			pl.away = pl.away or os.clock()
			if a[7] ~= CAR then if os.clock() - pl.away > 0.5 then h.Sit = false h.Jump = true end
			elseif os.clock() - pl.away > 3 and not pl.told then pl.told = true say("Sit in your car. The macro waits.") end
			return
		end
		pl.away, pl.told = nil, nil
		if a[7] == WALK then unrig() go, k = onFoot(dt, h, root) else go, k = pushed(dt, a[7], root, h, c) end
		if not pl then return end
	end
	if not pl.back and not events() or not pl or not go then return end
	pl.t += dt * val(ID, 4) * (type(k) == "number" and k or 1) * (pl.back and -1 or 1)
	if pl.okAt and os.clock() - pl.okAt > 3 then pl.okAt, pl.fails, pl.tried = nil, 0, {} end
	if pl.back and pl.t <= 0 then return again() end
	if pl.t < m.long or m.e[pl.ei] then return end
	pl.loops += 1
	release()
	local most, wait_ = val(ID, 2), val(ID, 3)
	if most > 0 and pl.loops >= most then return quit("The macro is done.") end
	if wait_ > 0 then pl.rest = os.clock() + wait_ end
	local far = not m.still and (at(m, 0) - root.Position).Magnitude or 0
	pl.wasBack = false
	again()
	if far > 6 then
		if val(ID, 5) == "Teleport" then unrig() put_(mode, root, h, c)
		elseif mode ~= WALK and far > 30 then pl.back, pl.t = true, m.long end
	end
end
local function step(dt, late)
	if not pl then return end
	local mode, root, h, c = body()
	if not mode then if not pl.dead then pl.dead = true release() unrig() end return end
	if pl.dead then pl.dead = nil again() say("You died, so the macro starts again.") end
	local foot = pl.m.still or mode == WALK and at(pl.m, pl.t) and select(2, at(pl.m, pl.t))[7] ~= FLY
	if foot ~= late then return end -- walking after Roblox's own controls, driving and flying before each physics step
	if hands() then
		if pl.free then
			if val(ID, 6) == "Stop" then return quit("You took over.") end
			if not pl.hands then say("Paused. Let go to carry on.") release() unrig() pl.way = nil end
			pl.hands = os.clock()
		end
	else pl.free = true end
	if pl.hands then
		if os.clock() - pl.hands < 1.5 then return end
		pl.hands, pl.best = nil, nil
	end
	tick_(dt, mode, root, h, c)
end
local function safe(dt, late)
	local ok, err = pcall(step, dt, late)
	if ok then return end
	warn("Zeko macro: " .. tostring(err))
	pcall(quit, "The macro doesn't work in this game.")
	pl = nil
end
on(Run.PreSimulation, function(dt) safe(dt, false) end)

---------------------------------------------------------------- the small bar on the screen
local function time_(s) s = math.floor(s) return string.format("%d:%02d", s // 60, s % 60) end
local function toggle(id) -- one click, from the screen, the page or the key
	if not isOn(ID) then S.on[ID] = true save() apply() end
	if act.active(id) then return act.halt(id) end
	if not isShut then shut(true) end
	if act.begin(id) then say(id == REC and "Recording. Do it once, then stop." or picked().name .. " is on.") end
end
local key = act.key
function act.key(k)
	if isOn(ID) then for _, id in { ID, REC } do if k.Name == keyOf(id) then return toggle(id) end end end -- while Macros is on its keys win, in a car too
	key(k)
end
local bar, follow = act.float(ID, 0.5, 0.2)
surface(bar, 0.72, "row")
local inside = make("Frame", bar, { AutomaticSize = AUTO.X, ZIndex = 2 })
bind(function() inside.Size = px(0, math.round(48 * L.ts)) end)
list(inside, 6, true)
make("UIPadding", inside, { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) })
local function pill_(i, pic, words, click)
	local lit = false
	local mode = function() return lit and "acc" or "soft" end
	local b = make("TextButton", inside, { AutomaticSize = AUTO.X, LayoutOrder = i })
	bind(function() b.Size = px(0, math.round(36 * L.ts)) end)
	surface(b, 0.55, mode)
	local in_ = make("Frame", b, { Size = dim(0, 0, 1, 0), AutomaticSize = AUTO.X, ZIndex = 2 })
	list(in_, 7, true)
	make("UIPadding", in_, { PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 13) })
	local image = icon(in_, D.icon[pic], 16, { LayoutOrder = 1 })
	bind(function() image.ImageColor3 = onTint(mode)() end)
	local l = text(in_, 14, "medium", onTint(mode), { Text = words, AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0), LayoutOrder = 2 })
	press(b, click)
	return b, l, function(is, pic_)
		if lit == is then return end
		lit = is
		local n = D.icon[is and "stop" or pic_] - 1
		image.ImageRectOffset = Vector2.new(D.cell * (n % D.across), D.cell * (n // D.across))
		runBinds()
	end
end
local recB, recL, recLit = pill_(1, "record", "Record", function() toggle(REC) end)
local playB, playL, playLit = pill_(2, "play", "Play", function() toggle(ID) end)
local doing = text(inside, 14, "medium", "ink", { AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0), LayoutOrder = 3, Visible = false })
make("UIPadding", doing, { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 8) })
local nameBox, nameText = field(inside, 0.66, "", { LayoutOrder = 4, Visible = false })
bind(function() nameBox.Size = px(math.round(170 * L.ts), math.round(36 * L.ts)) end)
local function nameDone()
	if naming and rename(naming, nameText.Text) then naming = nil if S.page == "controls" then redraw() end end
end
local nameSave = chip(inside, "Save", { h = 36, mode = "acc", order = 5 }, nameDone)
nameText.FocusLost:Connect(function(enter) if enter then nameDone() end end)
local asked
local drawnAt = 0
parts[ID] = function(dt)
	if not isOn(ID) then if rec then act.halt(REC) end if pl then act.halt(ID) end return end
	if rec then sample() end
	safe(dt, true)
	if pl and val(ID, 7) == "On" and not pl.hands and not pl.dead and not act.camera.flying() and not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
		local cam = workspace.CurrentCamera
		if cam.CameraType == Enum.CameraType.Custom then
			local _, a, b, k = at(pl.m, pl.t)
			local turn = math.atan2(math.sin(b[5] - a[5]), math.cos(b[5] - a[5]))
			local mid, far = cam.Focus.Position, (cam.CFrame.Position - cam.Focus.Position).Magnitude
			cam.CFrame = CFrame.new(mid) * CFrame.fromEulerAnglesYXZ(a[6] + (b[6] - a[6]) * k, a[5] + turn * k, 0) * CFrame.new(0, 0, far)
		end
	end
	follow()
	if os.clock() - drawnAt < 0.1 then return end
	drawnAt = os.clock()
	recLit(rec ~= nil, "record")
	playLit(pl ~= nil, "play")
	local now = picked()
	recB.Visible, playB.Visible = pl == nil, rec == nil and now ~= nil
	recL.Text, playL.Text = rec and "Stop" or "Record", pl and "Stop" or now and now.name or "Play"
	doing.Visible = rec ~= nil or pl ~= nil
	if asked ~= naming then asked = naming nameText.Text = "" nameText.PlaceholderText = naming and "Name " .. naming.name or "" end
	nameBox.Visible, nameSave.Visible = naming ~= nil, naming ~= nil
	if rec then doing.Text = time_(os.clock() - rec.from)
	elseif pl then
		local most = val(ID, 2)
		local what = pl.dead and "Waiting" or pl.hands and "Paused" or pl.told and "Sit in your car" or pl.way and not pl.way.early and not pl.way.join and "Getting unstuck" or pl.rest and "Waiting" or pl.back and "Going back" or math.floor(math.clamp(pl.t / pl.m.long, 0, 1) * 100) .. "%"
		doing.Text = (most == 1 and "" or pl.loops + 1 .. (most > 0 and " of " .. most or "") .. "  ") .. what
	end
end
order[#order + 1] = ID

---------------------------------------------------------------- the list in the menu
local sure
local WAYS = { [WALK] = "walking", [CAR] = "driving", [FLY] = "flying" }
function special.macros(parent)
	local now = picked()
	local top = make("Frame", parent, { Size = dim(1, 0, 0, 38), LayoutOrder = nextOrder() })
	list(top, 6, true)
	chip(top, "Record a new one", { mode = not now and "acc" or "soft", order = 1 }, function() toggle(REC) end)
	if not now then return end
	chip(top, "Play " .. now.name, { mode = "acc", order = 2 }, function() toggle(ID) end)
	local box = make("Frame", parent, { Size = dim(1, 0, 0, 38), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	list(box, 5, true, { Wraps = true })
	for i, m in M.list do
		chip(box, m.name, { mode = function() return picked() == m and "acc" or "soft" end, order = i }, function() M.pick, sure = m.name, nil act.halt(ID) keepFile() redraw() end)
	end
	local kinds, seen = {}, {}
	if not now.still then for _, q in now.p do if not seen[q[7]] then seen[q[7]] = true kinds[#kinds + 1] = WAYS[q[7]] end end end
	local n = 0
	for _, e in now.e do if e[4] == 1 or e[2] == "m" and e[3] == 1 then n += 1 end end
	if n > 0 then kinds[#kinds + 1] = n .. (n == 1 and " key or click" or " keys and clicks") end
	if #now.l > 0 then kinds[#kinds + 1] = #now.l .. (#now.l == 1 and " place learned" or " places learned") end
	text(parent, 13, "normal", "dim", { Text = time_(now.long) .. ", " .. table.concat(kinds, ", ") .. ". Only in this game.", TextWrapped = true, Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	local row_ = make("Frame", parent, { Size = dim(1, 0, 0, 44), LayoutOrder = nextOrder() })
	local box_, name = field(row_, 0.66, "New name", { Size = dim(1, -200, 1, 0) })
	local both = make("Frame", row_, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = dim(0, 0, 1, 0), AutomaticSize = AUTO.X })
	list(both, 6, true)
	local function fit() box_.Size = dim(1, -both.AbsoluteSize.X - 8, 1, 0) end
	both:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	name.Text = now.name
	local function renamed()
		if rename(now, name.Text) then if naming == now then naming = nil end redraw() end
	end
	chip(both, "Rename", { h = 44, order = 1 }, renamed)
	task.defer(fit)
	name.FocusLost:Connect(function(enter) if enter then renamed() end end)
	chip(both, sure == now and "Sure?" or "Delete", { h = 44, order = 2 }, function()
		if sure ~= now then sure = now return redraw() end
		sure = nil
		act.halt(ID)
		if naming == now then naming = nil end
		local _, i = named(now.name)
		table.remove(M.list, i)
		M.pick = M.list[1] and M.list[1].name or false
		keepFile()
		redraw()
	end)
end
act.macro = { playing = function() return pl end, recording = function() return rec end, all = M, save = keepFile }
act.off[#act.off + 1] = function() if rec then rec = nil end quit() end

end) into = binds if not ok then warn("Zeko page z-macros.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
-- Driving Empire only: deliveries with teleports. The page itself is in roblox/games/driving-empire.json, not on the site.
-- The game's own rules: 25 studs around a circle count, on foot too. A delivery faster than 10 seconds is not paid.
-- A trailer adds boxes and keeps them when you get out, but it is gone when you are far away, so each pickup gets a new one.
if game.GameId ~= 1202096104 then return end
local ID = "delivery"
local RS, parts, order = game:GetService("ReplicatedStorage"), act.camera.parts, act.camera.order
local me, Rem = game:GetService("Players").LocalPlayer, RS:WaitForChild("Remotes", 10)
local MODE = { Easy = "Safe", Hard = "HighRisk" }
local LEAST = 10.8 -- seconds from the first box to the drop-off
local s, last, run = nil, nil, 0 -- the delivery the game reports, how the last one ended, and the number of this run (a stop raises it)
local doing, done, money, least, best = "", 0, 0, LEAST, nil

on(Rem.DeliveryStateChanged.OnClientEvent, function(x) s = x end)
on(Rem.DeliveryCompleted.OnClientEvent, function(x) last = x end)
local function send(name, ...) Rem[name]:FireServer(...) end
local function root() local _, r = act.player.me() return r end
local function comma(n) local t = tostring(math.floor(n)) repeat local k t, k = t:gsub("^(%d+)(%d%d%d)", "%1,%2") until k == 0 return t end

local function work(n)
	local function live() return n == run end
	local function wait_(sec, f) -- true as soon as f is true
		local till = os.clock() + sec
		while live() do
			if f and f() then return true end
			if os.clock() > till then return false end
			task.wait(0.05)
		end
		return false
	end
	local function hum() local c = me.Character return c and c:FindFirstChildOfClass("Humanoid") end
	-- Leaves the seat. The game reports a car that teleports, and it measures a circle from the seat as long as there is one
	local function out()
		local h = hum()
		if not h then return false end
		for try = 1, 3 do
			local seat = h.SeatPart
			if not seat then return true end
			if try == 2 and seat:IsA("VehicleSeat") then seat:Sit(h) wait_(0.4) end -- half out: sit down properly, then leave
			if try == 3 and s and s.ItemsCarried == 0 then send("VehicleEvent", "Despawn") wait_(0.6) end
			h.Sit = false
			h:ChangeState(Enum.HumanoidStateType.Jumping)
			if wait_(0.7, function() return not h.SeatPart end) then wait_(0.1) if not h.SeatPart then return true end end
		end
		return h.SeatPart == nil
	end
	local function go(p)
		if not live() or not out() then return end
		local r = root()
		if not r then return end
		r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
		r.CFrame = CFrame.new(p + Vector3.new(0, 4, 0)) * r.CFrame.Rotation
	end
	-- Loads a far circle before the jump. Landing before it is there is what gets a delivery stuck
	local ahead
	local function load(p)
		if ahead == p then return end
		ahead = p
		task.spawn(function() pcall(me.RequestStreamAroundAsync, me, p, 5) end)
	end
	-- After a jump the game asks for the boxes before its server has seen you arrive. That is refused, and it never
	-- asks again while you stand there: the delivery is stuck. So the same question is sent once more a moment later
	local function ask(p)
		for _, x in game:GetService("CollectionService"):GetTagged("DeliveryLocation") do
			if x:IsA("BasePart") and (x.Position - p).Magnitude < 1 then send("DeliveryLocationInteracted", x) return end
		end
	end
	-- Stands in a circle until ready() is true. When nothing changes for a while: out of the circle and in again
	local function stand(p, ready, change, sec)
		go(p)
		local first = change()
		local seen, since, tries, till, again = first, os.clock(), 0, os.clock() + sec, os.clock() + 0.35
		while live() and os.clock() < till do
			if ready() then return true end
			local now, r = change(), root()
			if now ~= seen then seen, since = now, os.clock() end
			if now == first and os.clock() > again and r and (r.Position - p).Magnitude < 24 then again = os.clock() + 0.7 ask(p) end
			if os.clock() - since > 3 then
				tries += 1
				if tries > 4 then return false end
				doing = "Stuck, going out and in"
				go(p + Vector3.new(60, 3, 0))
				wait_(1.2) -- the game looks only once a second
				go(p)
				since, again = os.clock(), os.clock() + 0.35
			elseif r and (r.Position - p).Magnitude > 20 then go(p) end -- fell or was pushed out
			task.wait(0.05)
		end
		return live() and ready()
	end

	local function job(want)
		if not s then -- the game only tells it when something changes, so after a restart ask its own file
			local x = act.delivery.ask(function() return require(RS.Modules.Client.Jobs.Tasks.DeliveryJobTask).GetCurrentDeliveryState() end)
			if not s and type(x) == "table" and x.ItemsCarried then s = x end
		end
		if s and s.DeliveryMode == want then return true end
		if s and s.ItemsCarried > 0 then return true end -- first bring what is on board
		if me.Team and me.Team.Name == "Delivery Driver" then -- the game only tells the state when something changes
			if not s then send("SetDeliveryMode", want == "Safe" and "HighRisk" or "Safe") wait_(1.2) end
			send("SetDeliveryMode", want)
		else
			send("RequestStartJobSession", "Delivery", "jobPad", want)
		end
		if wait_(3, function() return s and s.DeliveryMode == want end) then return true end
		local near, far = nil, math.huge -- at a job circle it always works
		for _, x in game:GetService("CollectionService"):GetTagged("DeliveryLocation") do
			local r = root()
			local d = r and x:IsA("BasePart") and (x.Position - r.Position).Magnitude or math.huge
			if d < far then near, far = x, d end
		end
		if not near then return false end
		go(near.Position)
		wait_(1.5)
		send("RequestStartJobSession", "Delivery", "jobPad", want)
		return wait_(4, function() return s and s.DeliveryMode == want end)
	end

	local function mine() return workspace.Vehicles:FindFirstChild(me.Name) end
	-- The game still says "towing" for a moment after the trailer is gone, so look where it really is.
	-- It also takes away a trailer you were far from, so one that is not near you now doesn't count
	local function towed(p)
		local r = root()
		for _, x in workspace.Towables:GetChildren() do
			local o = x:FindFirstChild("Owner")
			if o and o:IsA("ObjectValue") and o.Value == me and (x:GetPivot().Position - p).Magnitude < 250 and r and (x:GetPivot().Position - r.Position).Magnitude < 300 then return s and s.IsTowing end
		end
		return false
	end
	local function trailer(p)
		if best == nil then doing = "Finding your best trailer" best = act.delivery.find() or false end
		if not best then return end
		doing = "Getting the trailer"
		local old, plain = mine(), s and s.MaxCapacity or 8
		if s and s.IsTowing then plain = 0 end
		go(p + Vector3.new(30, 2, 0))
		wait_(0.4)
		if not live() then return end
		local v = workspace.CurrentCamera.CFrame.LookVector
		v = Vector3.new(v.X, 0, v.Z)
		send("VehicleEvent", "SpawnHere", best.car, nil, nil, v.Magnitude > 0.01 and v.Unit or Vector3.zAxis, false)
		if not wait_(5, function() return mine() and mine() ~= old end) then return end
		-- The seat comes a moment after the truck. Leaving before that ends in a seat you can't get out of
		wait_(2, function() local h = hum() return h and h.SeatPart and mine() and h.SeatPart:IsDescendantOf(mine()) end)
		wait_(0.15)
		for _ = 1, 3 do
			local ok, got = pcall(function() return Rem.SpawnTowable:InvokeServer(best.trailer) end)
			if ok and got then break end
			if not wait_(1) and not live() then return end
		end
		wait_(4, function() return towed(p) and s.MaxCapacity > plain end)
	end

	local bad = 0
	while live() do
		local want, tow = MODE[val(ID, 2)], val(ID, 3) == "On"
		if not root() then doing = "Waiting for you" wait_(1) continue end
		if not s or s.DeliveryMode ~= want and s.ItemsCarried == 0 then
			doing = "Starting the job"
			if not job(want) then if live() then act.delivery.note = "The game gave no delivery job. Try again." end return end
		end
		if not live() then return end
		last = nil
		if s.ItemsCarried < s.MaxCapacity and (s.PackagesRemainingAtPickup or 1) > 0 and s.PickupPosition then
			local p = s.PickupPosition
			load(p)
			if tow and s.ItemsCarried == 0 and not towed(p) then trailer(p) end
			if not live() then return end
			doing = "Loading boxes"
			stand(p, function() return not s or last or s.ItemsCarried > 0 and (s.ItemsCarried >= s.MaxCapacity or s.PackagesRemainingAtPickup == 0) end, function()
				if s and s.ItemsCarried > 0 and s.DestinationPosition then load(s.DestinationPosition) end
				if s and s.ItemsCarried > 0 then doing = "Loading " .. s.ItemsCarried .. " of " .. s.MaxCapacity end
				return s and s.ItemsCarried
			end, 40)
		end
		if live() and s and s.ItemsCarried > 0 and s.DestinationPosition then
			local at = s.DeliveryStartTime
			doing = "Waiting for the timer"
			wait_(least + 1, function() return not s or workspace:GetServerTimeNow() - at >= least end)
			if live() and s and s.DestinationPosition then
				doing = "Delivering"
				stand(s.DestinationPosition, function() return last ~= nil or not s end, function() return s and tostring(s.IsDropping) .. tostring(s.ItemsDropped) end, 30)
			end
		end
		if last and not last.FailureReason and not last.BelowMinCutoff and (last.CashReward or 0) > 0 then
			done += 1 money += last.CashReward bad = 0
		elseif live() then
			bad += 1
			if last and last.BelowMinCutoff then least = math.min(least + 2, 20) end
			if bad >= 4 then act.delivery.note = "Deliveries don't work right now, so it stopped." return end
			wait_(1)
		end
		wait_(0.3)
	end
end

-- Reading the game's own files takes rights away from the thread, so each question gets its own one
act.delivery = {}
function act.delivery.ask(f)
	local got, ended
	task.spawn(function() local ok, x = pcall(f) got, ended = ok and x or nil, true end)
	local till = os.clock() + 6
	while not ended and os.clock() < till do task.wait(0.05) end
	return got
end
-- Your truck and trailer that carry the most
function act.delivery.find()
	return act.delivery.ask(function()
		local got
		local M = RS.Modules.Shared
		local V, T, Data = require(M.Vehicles.VehicleUtil), require(M.Towables.TowablesUtil), require(M.DataManager.Data.TowablesData)
		local can = {}
		for id, c in T.GetEnabledTowables() do
			id = type(id) == "string" and id or c.TowableId
			local ok, own = pcall(Data.IsTowableUnlocked, me, id)
			if (c.CargoCapacity or 0) > 0 and (c.IsFree and not c.Event or ok and own) then can[#can + 1] = { id = id, n = c.CargoCapacity, name = c.DisplayName, order = c.LayoutOrder or 0 } end
		end
		table.sort(can, function(a, b) if a.n ~= b.n then return a.n > b.n end return a.order < b.order end)
		for k, x in V.GetOwnedVehicleIdSet(me) do
			local car = type(k) == "string" and k or x
			local okx, extra = pcall(V.GetVehicleExtraCargoCapacity, car)
			extra = okx and tonumber(extra) or 0
			local okt, kind = pcall(V.GetVehicleType, car)
			local semi = okt and tostring(kind) == "Semi" -- the long one, when two carry the same
			for _, t in can do
				if got and (t.n + extra < got.n or t.n + extra == got.n and (got.semi or not semi)) then break end
				local ok, yes = pcall(T.CanVehicleTowTowable, car, t.id, me)
				if ok and yes then got = { car = car, trailer = t.id, n = t.n + extra, name = t.name, semi = semi } break end
			end
		end
		return got
	end)
end

local function here() return S.page == "drivingempire" and not isShut end
act.run[ID] = {
	start = function()
		if act.active("farm") then act.halt("farm") end
		run += 1
		local n = run
		done, money, least, doing, act.delivery.note, best = 0, 0, LEAST, "Starting", nil, best or nil
		task.spawn(function()
			local ok, err = pcall(work, n)
			if not ok then warn("Zeko deliveries: " .. tostring(err)) end
			if n ~= run then return end
			run += 1
			act.stopped(ID)
			say(act.delivery.note or "Deliveries stopped.")
			if here() then redraw() end
		end)
	end,
	stop = function() run += 1 if done > 0 then say(done .. (done == 1 and " delivery, " or " deliveries, ") .. comma(money) .. " earned.") end end,
}
act.off[#act.off + 1] = function() run += 1 end
local function toggle()
	if act.active(ID) then act.halt(ID) if here() then redraw() end return end
	if not isOn(ID) then S.on[ID] = true save() apply() end
	if act.begin(ID) and not isShut then shut(true) end
end
local step = act.workbar(ID, 0.5, 0.36, "Start deliveries", toggle, function() return act.active(ID), doing .. (done > 0 and "  |  " .. done .. " done, " .. comma(money) or "") end)
parts[ID] = function()
	if not isOn(ID) then if act.active(ID) then act.halt(ID) end return end
	step()
end
order[#order + 1] = ID
function act.delivery.info() return { done = done, money = money, doing = doing, state = s, best = best } end

function special.delivery(parent)
	local top = make("Frame", parent, { Size = dim(1, 0, 0, 38), LayoutOrder = nextOrder() })
	list(top, 6, true)
	chip(top, act.active(ID) and "Stop" or "Start deliveries", { mode = "acc", order = 1 }, toggle)
end

end) into = binds if not ok then warn("Zeko page zz-driving-empire.lua: " .. tostring(err)) end end

---------------------------------------------------------------- mouse and keys
local grab
local Gui = game:GetService("GuiService")
stage.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 and not big then
		local m, p = UIS:GetMouseLocation(), S.pos or { 0.5, 0.5 }
		grab = { m.X, m.Y, p[1], p[2] }
	end
end)
local function mouseMoved()
	local m = UIS:GetMouseLocation()
	if slide then slide(m.X) end
	if grab then
		S.pos = { math.clamp(grab[3] + (m.X - grab[1]) / view.X, 0.1, 0.9), math.clamp(grab[4] + (m.Y - grab[2]) / view.Y, 0, 1.4) }
		place()
	end
	if pillGrab then dragPill(m) end
	if spin then
		local x, y = m.X - view.X / 2, m.Y - view.Y / 2
		local i = math.round((math.deg(math.atan2(y, x)) + 450) % 360 / 72) % 5 + 1
		point(math.sqrt(x * x + y * y) > 46 and S.slots[i] and i or nil)
	end
	if stage.Visible and L.live > 0 then
		local at, size = stage.AbsolutePosition, stage.AbsoluteSize
		local x, y = (m.X - at.X) / math.max(size.X, 1), (m.Y - INSET - at.Y) / math.max(size.Y, 1)
		spot.Position = UDim2.fromScale(x, y)
		liveGrad.Offset = Vector2.new(x - 0.5, y - 0.5)
	end
end
-- Asked every frame: the move event can come before the new position is known
local lastX, lastY
on(Run.RenderStepped, function() local m = UIS:GetMouseLocation() if m.X ~= lastX or m.Y ~= lastY then lastX, lastY = m.X, m.Y mouseMoved() end end)
on(UIS.InputEnded, function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then slide = nil if L.hold then L.hold = false apply() end if pillGrab then pillGrab = nil save() end if grab then grab = nil save() end end
	if input.KeyCode == Enum.KeyCode.RightBracket and spin and spin.held then closeWheel(true) end
end)
local NUM = { [Enum.KeyCode.One] = 1, [Enum.KeyCode.Two] = 2, [Enum.KeyCode.Three] = 3, [Enum.KeyCode.Four] = 4, [Enum.KeyCode.Five] = 5 }
on(UIS.InputBegan, function(input)
	local k, box = input.KeyCode, UIS:GetFocusedTextBox()
	if box then
		if input.UserInputType == Enum.UserInputType.MouseButton1 and box:IsDescendantOf(gui) then passClick(box, gui) end
		return
	end
	if input.UserInputType == Enum.UserInputType.Keyboard and act.heard(k) then return end
	if k == Enum.KeyCode.RightShift then shut(not isShut)
	elseif k == Enum.KeyCode.RightBracket then openWheel(true)
	elseif spin and NUM[k] and S.slots[NUM[k]] then point(NUM[k]) closeWheel(true)
	elseif k == Enum.KeyCode.K and (UIS:IsKeyDown(Enum.KeyCode.LeftMeta) or UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightMeta)) then shut(false) task.defer(function() search:CaptureFocus() end)
	elseif not Gui.MenuIsOpen then act.key(k) end
end)
-- Roblox's own menu (Escape) always comes first
on(Gui.MenuOpened, function() closeWheel(false) gui.Enabled = false end)
on(Gui.MenuClosed, function() gui.Enabled = true end)
on(UIS.WindowFocusReleased, function() closeWheel(false) slide, grab, pillGrab, L.hold = nil, nil, nil, false apply() end)
on(Run.RenderStepped, function()
	if L.drift and stage.Visible then wallSpot(os.clock()) end
	if isShut then
		frames += 1
		if os.clock() - since > 0.5 then fps = math.round(frames / (os.clock() - since)) frames, since = 0, os.clock() pillWords() end
	end
	if saveAt and os.clock() > saveAt then saveNow() end
	local now = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or view
	if now ~= view and now.X > 10 then view = now apply() end
end)
task.spawn(function()
	while alive do
		task.wait(1.5)
		if alive and stage.Visible and S.page == "appearance" then
			local new, id = scan()
			if new and id and not S.edit then put("wallpaper", 0, id) done() say("Your photo is the wallpaper now.") elseif new then done() end
		end
	end
end)

local Zeko = { version = D.version, state = S, look = L, act = act, put = put, val = val, apply = apply, redraw = redraw, shut = shut, openWheel = openWheel, closeWheel = closeWheel, point = point, facts = facts, gui = gui, rows = rows, stage = stage, link = link, scan = scan, peek = function(p) peek = p apply() end }
function Zeko.stop()
	if not alive then return end
	alive = false
	if saveAt then saveNow() end
	for _, c in conns do c:Disconnect() end
	act.cameraOff()
	for _, f in act.off do pcall(f) end
	gui:Destroy()
	frost:Destroy()
	if genv.Zeko == Zeko then genv.Zeko = nil end
end
genv.Zeko = Zeko

apply()
redraw()
bar()
gui.Parent = gethui()
frost.Parent = game:GetService("Lighting")
if genv.ZekoAuto then shut(true, true) else play(true) end -- started by itself: only the pill
