-- Zeko 1.22
local Http, UIS, Run, Asset = game:GetService("HttpService"), game:GetService("UserInputService"), game:GetService("RunService"), game:GetService("AssetService")
local D = Http:JSONDecode([==[{"version":"1.22","sprite":"1.22-e61702bc","logo":12,"games":[{"game":1202096104,"page":{"id":"drivingempire","name":"Driving Empire","fresh":0,"pic":50},"features":[{"id":"delivery","page":"drivingempire","name":"Deliveries","does":"Delivers again and again with teleports. Hard pays more, but outlaws can rob you. Trailer carries more boxes. The game can ban you for this.","opts":["delivery|Now|now","choice|Mode|Easy,Hard","choice|Trailer|Off,On"]}]}],"cell":76,"across":13,"icon":{"carfly":13,"roadster":14,"cartrick":15,"donut":16,"wheelie":17,"twowheels":18,"carhop":19,"corkscrew":20,"cardance":21,"carboost":22,"carnitro":23,"speedhold":24,"carbrake":25,"carsharp":26,"carcorner":27,"cargrip":28,"autopilot":29,"carrec":30,"carmark":31,"carwalls":32,"unstuck":33,"seatlock":34,"cardock":35,"cardash":36,"carshow":37,"panel":38,"star":39,"starred":40,"pointer":41,"minus":42,"grow":43,"shrink":44,"down":45,"lock":46,"unlock":47,"plus":48,"close":49,"drivingempire":50},"themes":[{"id":"zeko","name":"Zeko Velvet","group":"Rich","wall":"velvet","bg":"#1e151d","w1":"#3e2c3a","w2":"#1c131b","acc":"#ff7566"},{"id":"oxblood","name":"Oxblood","group":"Rich","wall":"oxblood","bg":"#160a0c","w1":"#381418","w2":"#14080a","acc":"#ff7a6c"},{"id":"emerald","name":"Emerald","group":"Rich","wall":"emerald","bg":"#0a1713","w1":"#17382e","w2":"#091511","acc":"#e9d290"},{"id":"rose","name":"Rose Quartz","group":"Rich","wall":"rosequartz","bg":"#1f141a","w1":"#4a2c39","w2":"#1c1117","acc":"#ffb6c6"},{"id":"dusk","name":"Desert Dusk","group":"Rich","wall":"dunes","bg":"#1e1216","w1":"#48262a","w2":"#1a0f13","acc":"#ffb57d"},{"id":"black","name":"OLED Black","group":"Black","wall":"none","bg":"#000000","w1":"#000000","w2":"#000000","acc":"#f2f3f5","line":true,"set":{"opacity.0":100,"glass":false}},{"id":"obsidian","name":"Obsidian","group":"Black","wall":"obsidian","bg":"#0b0c0e","w1":"#24272c","w2":"#0a0b0d","acc":"#d3dce7"},{"id":"carbon","name":"Carbon","group":"Black","wall":"carbon","bg":"#0d0e10","w1":"#25272b","w2":"#0c0d0f","acc":"#ff7a4a"},{"id":"blackgold","name":"Black Gold","group":"Black","wall":"goldwaves","bg":"#0d0a05","w1":"#2b2110","w2":"#0b0804","acc":"#f2cb68"},{"id":"glacier","name":"Glacier","group":"Cool","wall":"glacier","bg":"#0a151d","w1":"#1a3a4b","w2":"#09131a","acc":"#a5e6fb"},{"id":"sapphire","name":"Sapphire","group":"Cool","wall":"sapphire","bg":"#0a0e20","w1":"#1a2658","w2":"#090c1c","acc":"#98baff"},{"id":"moonlight","name":"Moonlight","group":"Cool","wall":"moonlight","bg":"#0d131c","w1":"#24344a","w2":"#0b1018","acc":"#c6daf4"},{"id":"deepsea","name":"Deep Sea","group":"Cool","wall":"deepsea","bg":"#07161b","w1":"#103a46","w2":"#061318","acc":"#76e6d9"},{"id":"aurora","name":"Aurora","group":"Cool","wall":"aurora","bg":"#081418","w1":"#143640","w2":"#071114","acc":"#66f0bb"},{"id":"liquid","name":"Liquid","group":"From Future Hub","wall":"spheres","bg":"#0c0e16","w1":"#2a3147","w2":"#0a0c13","acc":"#6aaeff"},{"id":"neon","name":"Neon Circuit","group":"From Future Hub","wall":"neon","bg":"#120809","w1":"#331315","w2":"#100708","acc":"#ff6650"}],"walls":[{"id":"velvet","name":"Velvet"},{"id":"obsidian","name":"Obsidian"},{"id":"glacier","name":"Glacier"},{"id":"sapphire","name":"Sapphire"},{"id":"emerald","name":"Emerald"},{"id":"oxblood","name":"Oxblood"},{"id":"rosequartz","name":"Rose Quartz"},{"id":"moonlight","name":"Moonlight"},{"id":"dunes","name":"Desert Dusk"},{"id":"aurora","name":"Aurora"},{"id":"deepsea","name":"Deep Sea"},{"id":"carbon","name":"Carbon"},{"id":"goldwaves","name":"Gold Waves"},{"id":"spheres","name":"Spheres"},{"id":"neon","name":"Neon Circuit"}],"pages":[{"id":"home","name":"Home","pic":1,"fresh":0},{"id":"appearance","name":"Appearance","pic":2,"fresh":0},{"id":"player","name":"Player","pic":3,"fresh":0},{"id":"camera","name":"Camera","pic":4,"fresh":0},{"id":"world","name":"World","pic":5,"fresh":0},{"id":"screen","name":"Screen","pic":6,"fresh":0},{"id":"controls","name":"Controls","pic":7,"fresh":0},{"id":"farm","name":"Farm","pic":8,"fresh":0},{"id":"vehicle","name":"Vehicle","pic":9,"fresh":2},{"id":"speed","name":"Performance","pic":10,"fresh":0},{"id":"settings","name":"Settings","pic":11,"fresh":0}],"features":[{"id":"alloff","page":"home","name":"Everything off","does":"Stops every function. Your settings stay.","opts":["key|Key|BackSlash"],"fixed":true},{"id":"favourites","page":"home","name":"Favourites","does":"Functions you marked with the star.","opts":[],"fixed":true},{"id":"profiles","page":"home","name":"Settings for each game","does":"Each game keeps its own switches and values. Look, keys and favourites are the same everywhere.","opts":[],"on":true},{"id":"slots","page":"appearance","name":"My slots","does":"They keep the look only. Everything else saves by itself.","key":"]","opts":["slots|Slots|5"],"fixed":true},{"id":"theme","page":"appearance","name":"Themes","does":"Point to preview, click to keep.","opts":["gallery|Theme|themes|obsidian"],"fixed":true},{"id":"wallpaper","page":"appearance","name":"Wallpaper","does":"Goes with any theme.","opts":["gallery|Picture|walls|auto","slider|Strength|0|100|100|%","slider|Darken|0|90|15|%","slider|Zoom|100|200|100|%","choice|Motion|Still,Slow drift"],"fixed":true},{"id":"photo","page":"appearance","name":"Your own photo","does":"From your computer, a link or a Roblox image ID.","opts":["upload|Photo|image","link|Address|image"],"fixed":true},{"id":"glass","page":"appearance","name":"Liquid glass","does":"Turn it off for a flat look. Frosted blurs the game behind the menu.","opts":["choice|Style|Clear,Frosted,Dark","slider|Edge light|0|100|60|%","slider|Shine|0|100|40|%","slider|Follows mouse|0|100|70|%"],"on":true},{"id":"opacity","page":"appearance","name":"Window opacity","does":"0 keeps only the text and buttons.","opts":["slider|Opacity|0|100|86|%"],"fixed":true},{"id":"autocolor","page":"appearance","name":"Theme from picture","does":"Builds every colour from your wallpaper.","opts":["choice|Mood|Soft,Strong"]},{"id":"readable","page":"appearance","name":"Readable text","does":"Darkens bright pictures behind the text.","opts":["choice|Amount|Normal,Extra"],"on":true},{"id":"size","page":"appearance","name":"Size and spacing","does":"The button next to the page name hides the left side.","opts":["slider|Menu size|70|120|100|%","slider|Text size|85|125|100|%","slider|Row spacing|2|18|7|px","choice|Sidebar|Full,Icons only,Hidden"],"fixed":true},{"id":"shape","page":"appearance","name":"Shape and shadow","does":"Corners and how much the window floats.","opts":["slider|Round corners|0|32|18|px","slider|Shadow|0|100|60|%"],"fixed":true},{"id":"font","page":"appearance","name":"Font","does":"For the whole menu.","opts":["choice|Font|Inter,Nunito,Montserrat"],"fixed":true},{"id":"anim","page":"appearance","name":"Opening and pill","does":"How the menu opens. Drag the pill anywhere, or hide it and use the key in Settings.","opts":["choice|Style|Grow from pill,Zoom,Slide,Fade","slider|Time|0.1|1|0.4|s","choice|Pill shows|Name,Clock,FPS,Hidden"],"on":true},{"id":"speed","page":"player","name":"Walk speed","section":"Move","does":"Walk and run faster. Try another method if a game locks your speed.","opts":["key|Key|B","choice|Key mode|Press,Hold","slider|Speed|16|200|40|","choice|Method|Normal,CFrame,Velocity"]},{"id":"jump","page":"player","name":"Jump","section":"Move","does":"Air jumps let you jump again while you fall. Velocity is for games that lock your jump.","opts":["key|Key|J","choice|Key mode|Press,Hold","slider|Height|7|100|20|","choice|Air jumps|Off,On","choice|Method|Normal,Velocity"]},{"id":"fly","page":"player","name":"Fly","section":"Move","does":"W A S D, Space up, Q down, Shift faster. Try another method if a game stops you.","opts":["key|Key|F","choice|Key mode|Press,Hold","slider|Speed|10|200|50|","choice|Style|Normal,Superhero","choice|Method|Normal,Velocity,CFrame"]},{"id":"airwalk","page":"player","name":"Air walk","section":"Move","does":"Walk on air at the height you are. Jump to go a step higher, hold Q to go lower.","opts":["key|Key|X","choice|Key mode|Press,Hold"]},{"id":"noclip","page":"player","name":"Walk through walls","section":"Move","does":"Floors still hold you. CFrame is for games that keep making you solid.","opts":["key|Key|N","choice|Key mode|Press,Hold","choice|Method|Normal,CFrame"]},{"id":"water","page":"player","name":"Walk on water","section":"Move","does":"Water holds you like solid ground.","opts":["key|Key|H","choice|Key mode|Press,Hold"]},{"id":"clicktp","page":"player","name":"Click teleport","section":"Teleport and use","does":"Hold the key and click where you want to be.","opts":["key|Key|T","choice|Key mode|Hold,Press"]},{"id":"back","page":"player","name":"Back to where you died","section":"Teleport and use","does":"Takes you back to where you last stood before you died.","opts":["key|Key|Y","choice|When|I press the key,By itself"]},{"id":"instant","page":"player","name":"Instant interact","section":"Teleport and use","does":"E buttons work right away, without holding. Not in games that check it.","opts":[]},{"id":"interact","page":"player","name":"Auto interact","section":"Teleport and use","does":"Presses E buttons for you when you walk past.","opts":["interact|Things|interact","choice|The same thing|Once each visit,Again and again"]},{"id":"obby","page":"player","name":"Obby helper","section":"Teleport and use","does":"Takes you to the next checkpoint. Some obbies notice when you skip.","opts":["key|Key|C","obby|Go to|obby","slider|Wait at each|0.5|10|1.5|s"]},{"id":"antivoid","page":"player","name":"Anti-void","section":"Protection","does":"Catches you when you fall off the map. Safe spot puts you back, Bounce throws you up again.","opts":["choice|When you fall|Safe spot,Bounce"]},{"id":"nofall","page":"player","name":"No fall damage","section":"Protection","does":"Slows you down just before you land. Works in games that look at your landing speed.","opts":[]},{"id":"shield","page":"player","name":"Kill-part shield","section":"Protection","does":"Lava, spikes and other deadly parts can't touch you. It can miss some.","opts":[]},{"id":"antifling","page":"player","name":"Anti-fling","section":"Protection","does":"Other players can't push or fling you.","opts":[]},{"id":"antiragdoll","page":"player","name":"Anti-ragdoll","section":"Protection","does":"You stay on your feet when something tries to knock you over.","opts":[]},{"id":"fov","page":"camera","name":"Field of view","does":"See more of the game around you, or less.","opts":["slider|Angle|40|120|90|°"]},{"id":"zoom","page":"camera","name":"Zoom key","does":"Look closer with a key.","opts":["key|Key|Z","choice|Key mode|Hold,Press","slider|Strength|2|10|4|x"]},{"id":"freecam","page":"camera","name":"Free camera","does":"You stay where you are. Mouse to look, W A S D to move, Q and E down and up, Shift faster.","opts":["key|Key|G","choice|Key mode|Press,Hold","choice|Style|Fly,Circle me","slider|Speed|1|100|30|","slider|Smoothness|0|100|50|%","slider|Tilt|-45|45|0|°"]},{"id":"view","page":"camera","name":"First or third person","does":"Pick your view, also in games that lock it. Some games use their own camera and won't change.","opts":["choice|View|First,Third,Shoulder","slider|Distance|4|30|12|"]},{"id":"zoomout","page":"camera","name":"Zoom out further","does":"Scroll out much further than the game allows.","opts":["slider|Limit|100|1000|400|"]},{"id":"find","page":"world","name":"Find anything","section":"Find","does":"Type a word like key, chest or door. It glows through walls and shows how far it is. Click one to go there.","opts":["find|Find|find"]},{"id":"bright","page":"world","name":"Full bright","section":"Light and weather","does":"See clearly at night and in dark places.","opts":["slider|Strength|20|100|70|%"]},{"id":"time","page":"world","name":"Time of day","section":"Light and weather","does":"Pick the hour you see, only on your screen.","opts":["slider|Hour|0|24|14|h","choice|Time|Stand still,Slowly moving"]},{"id":"haze","page":"world","name":"Fog","section":"Light and weather","does":"0 takes the fog away. More adds it.","opts":["slider|Amount|0|100|0|%"]},{"id":"weather","page":"world","name":"Hide rain and snow","section":"Light and weather","does":"Turns off weather that blocks your view.","opts":[]},{"id":"look","page":"world","name":"Colour look","section":"Light and weather","does":"Changes the mood of the whole picture.","opts":["choice|Look|Warm,Cold,Vivid,Film,Black and white","slider|Strength|10|100|70|%"]},{"id":"crosshair","page":"screen","name":"Crosshair","does":"Your own marker in the middle of the screen.","opts":["preview|Preview|crosshair","choice|Shape|Cross,Dot,Circle","slider|Size|4|40|14|","choice|Colour|White,Green,Red,Theme"]},{"id":"stats","page":"screen","name":"FPS, ping and speed","does":"A small bar. Drag it anywhere while Zeko is open.","opts":["choice|Show|All,FPS and ping,FPS","choice|Speed in|mph,km/h,studs"]},{"id":"keysview","page":"screen","name":"Key display","does":"Shows the keys you press, useful in videos. Drag it anywhere while Zeko is open.","opts":["choice|Show|Keys and mouse,Keys","slider|Size|60|160|100|%"]},{"id":"cursor","page":"screen","name":"Cursor","does":"Your own cursor in every game, also in first person.","opts":["choice|Shape|Arrow,Dot,Ring","slider|Size|60|200|100|%","choice|Colour|White,Theme,Green,Red"]},{"id":"shiftlock","page":"controls","name":"Shift lock","section":"Mouse and walking","does":"Locks the mouse and turns you with the camera, also in games without it.","opts":["key|Key|V","choice|Key mode|Press,Hold"]},{"id":"autowalk","page":"controls","name":"Auto walk","section":"Mouse and walking","does":"Keeps you walking where you look. A and D steer, W or S stops it.","opts":["key|Key|U"]},{"id":"autoclick","page":"controls","name":"Auto clicker","section":"Mouse and walking","does":"Clicks where your mouse is. Waits while a menu is open.","opts":["key|Key|K","choice|Key mode|Press,Hold","slider|Clicks a second|1|30|10|"]},{"id":"sensitivity","page":"controls","name":"Mouse speed","section":"Mouse and walking","does":"Each game remembers its own speed.","opts":["slider|Speed|10|300|100|%"]},{"id":"macros","page":"controls","name":"Macros","section":"Macros","does":"Do something once and Zeko repeats it. Each game keeps its own. Repeat 0 goes on until you stop it.","opts":["macros|Macros|macros","slider|Repeat|0|200|1|x","slider|Wait between|0|60|0|s","slider|Faster|0.5|3|1|x","choice|Way back|Walk,Teleport","choice|When you move|Pause,Stop","choice|Turn the camera|On,Off"]},{"id":"farm","page":"farm","name":"Farm","does":"Collect something once to save it, or let Zeko find things. Games that check for farming can ban you.","opts":["farm|Things|things","choice|How to move|Auto,Walk,Fly,Instant","slider|Speed|20|250|90|","choice|Save what I collect|On,Off"]},{"id":"carfly","page":"vehicle","name":"Car fly","group":"Fly","short":"Fly","does":"Flies anything you sit in or ride, even a chair. W A S D, E up, Q down, Shift faster. Hold the right mouse button to steer.","opts":["key|Key|Y","choice|Key mode|Press,Hold","slider|Speed|10|1000|150|","slider|Faster with Shift|1.5|5|2|x","choice|Steering|Steer,Look,Free","slider|Turn speed|30|240|100|°","slider|Climb speed|10|100|50|%","slider|Smoothness|1|10|5|","slider|Lean in turns|0|45|20|°","choice|Tilt when climbing|On,Off","choice|Through walls|Off,On"],"tag":"Updated"},{"id":"roadster","page":"vehicle","name":"Roadster","group":"Fly","short":"Roadster","does":"Hovers over the ground. W A S D, E up, Q down, Shift for thrust. Hold the right mouse button to steer.","opts":["key|Key|Semicolon","choice|Key mode|Press,Hold","slider|Speed|40|1000|160|","slider|Thrust with Shift|120|500|220|%","choice|Steering|Steer,Look,Free","slider|Turn speed|30|240|100|°","slider|Smoothness|1|10|5|","slider|Lean in turns|0|60|28|°","slider|Start height|0|80|0|","choice|Hold height|On,Off","choice|Float|On,Off","choice|Through walls|Off,On"],"tag":"Updated"},{"id":"cartrick","page":"vehicle","name":"Car tricks","group":"Fly","short":"Tricks","does":"A roll while you fly. Hold W for a front flip, S for a back flip, A or D to pick the side.","opts":["key|Key|K"]},{"id":"donut","page":"vehicle","name":"Donut","group":"Show","short":"Donut","does":"Spins in tight circles on one spot. A or D picks the side, W and S move the circle.","opts":["key|Key|G","choice|Key mode|Press,Hold","slider|Spin speed|120|720|330|°","slider|Circle size|0|25|7|"]},{"id":"wheelie","page":"vehicle","name":"Wheelie","group":"Show","short":"Wheelie","does":"Drives on the back wheels. W A S D as always.","opts":["key|Key|Quote","choice|Key mode|Press,Hold","slider|Top speed|20|300|90|","slider|How high|12|60|30|°"]},{"id":"twowheels","page":"vehicle","name":"Two wheels","group":"Show","short":"Two wheels","does":"Drives on one side. Hold A or D when you start to pick the side.","opts":["key|Key|LeftBracket","choice|Key mode|Press,Hold","slider|Top speed|20|300|90|","slider|Lean|15|55|36|°"]},{"id":"carhop","page":"vehicle","name":"Hop and flip","group":"Show","short":"Hop","does":"Jumps off the road, flips and lands on its wheels. Front flip, S for a back flip, A or D for a roll.","opts":["key|Key|K","slider|Height|6|60|14|","choice|Trick|By your keys,Front flip,Back flip,Roll,Only hop"]},{"id":"corkscrew","page":"vehicle","name":"Corkscrew","group":"Show","short":"Corkscrew","does":"A big jump that turns and rolls at the same time. A or D picks the side.","opts":["key|Key|Backquote","slider|Height|12|80|22|","slider|Rolls|1|3|1|"]},{"id":"cardance","page":"vehicle","name":"Car dance","group":"Show","short":"Dance","does":"Bounces and rocks to a beat, like a lowrider. You can drive slowly too.","opts":["key|Key|Minus","choice|Key mode|Press,Hold","slider|Beats a minute|60|180|110|"]},{"id":"carboost","page":"vehicle","name":"Boost","group":"Drive","short":"Boost","does":"Hold the gas and the car keeps getting faster, up to your top speed.","opts":["key|Key|B","choice|Key mode|Press,Hold","slider|Top speed|50|1500|450|","slider|Acceleration|10|400|70|"]},{"id":"carnitro","page":"vehicle","name":"Nitro","group":"Drive","short":"Nitro","does":"A burst of speed while you hold the button.","opts":["key|Key|LeftShift","choice|Key mode|Hold,Press","slider|Power|120|400|200|%"]},{"id":"speedhold","page":"vehicle","name":"Cruise","group":"Drive","short":"Cruise","does":"Keeps the speed you have. W takes it faster, S or Space stops it.","opts":["key|Key|Equals"]},{"id":"carbrake","page":"vehicle","name":"Strong brakes","group":"Drive","short":"Brakes","does":"Stops the car fast, also in the air. It can help when you reverse too.","opts":["key|Key|Space","choice|Key mode|Hold,Press","choice|When you reverse|Off,On"]},{"id":"carsharp","page":"vehicle","name":"Sharp turns","group":"Drive","short":"Sharp turns","does":"Turns tighter and slides less wide.","opts":["slider|Strength|10|100|50|%","slider|Softness|1|10|5|"]},{"id":"carcorner","page":"vehicle","name":"Corner brake","group":"Drive","short":"Corner brake","does":"Slows down when you take a tight turn too fast.","opts":["slider|Corner speed|40|400|120|"]},{"id":"cargrip","page":"vehicle","name":"Better handling","group":"Drive","short":"Handling","does":"Grip stops sliding, Steering help stops spin-outs, Stability stops rolling.","opts":["choice|Grip|On,Off","choice|Steering help|On,Off","choice|Stability|On,Off"]},{"id":"autopilot","page":"vehicle","name":"Autopilot","group":"Autopilot","short":"Autopilot","does":"Drives your route. 0 means no limit.","opts":["key|Key|P","routes|Routes|routes","choice|Speed|As recorded,Fixed","slider|Faster|0.5|4|1|x","slider|Fixed speed|20|1000|150|","slider|Speed limit|0|1000|0|","choice|At the end|Stop,Loop,Back and forth","choice|Way back|Drive,Teleport","choice|Direction|Forward,Backward","slider|Wait at the end|0|60|0|s","slider|Loops|0|200|0|","slider|Minutes|0|240|0|","choice|When you drive|Stop,Pause,Ignore","slider|Carry on after|1|10|2|s","choice|Through walls|On,Off","choice|Route line|Off,On"]},{"id":"carrec","page":"vehicle","name":"Record a route","group":"Autopilot","short":"Record","does":"Click, drive, and click again to save.","opts":["key|Key|Comma"]},{"id":"carmark","page":"vehicle","name":"Stops on the route","group":"Autopilot","short":"Mark a stop","does":"Mark a stop while you record. The autopilot can press the nearest E button there.","opts":["key|Key|Period","slider|Stop for|0|30|3|s","choice|Press E|On,Off","slider|Reach|5|60|20|"]},{"id":"carwalls","page":"vehicle","name":"Drive through walls","group":"Help","short":"Walls","does":"Walls and buildings let the car through, the road stays solid.","opts":["key|Key|J","choice|Key mode|Press,Hold"]},{"id":"unstuck","page":"vehicle","name":"Unstuck","group":"Help","short":"Unstuck","does":"Lifts the car and sets it level.","opts":["key|Key|U","choice|When upside down|Only the button,By itself"]},{"id":"seatlock","page":"vehicle","name":"Seat lock","group":"Help","short":"Seat lock","does":"The jump key can't throw you out of the car.","opts":[]},{"id":"cardock","page":"vehicle","name":"Car buttons","group":"On the screen","short":"Car buttons","does":"Buttons on the screen, and their keys, while you drive or ride. Open the lock to change them.","opts":["slider|Size|60|160|100|%"]},{"id":"cardash","page":"vehicle","name":"Speed display","group":"On the screen","short":"Speed","does":"Speed, gear, height and what is running. Drag it while the menu is open.","opts":["choice|Speed in|mph,km/h,studs"]},{"id":"fpscap","page":"speed","name":"FPS limit","does":"Lower means less heat and a longer battery.","opts":["slider|Limit|30|240|120|"]},{"id":"background","page":"speed","name":"Rest in the background","does":"Lowers the FPS while you use another app.","opts":["slider|FPS|5|60|15|"]},{"id":"presets","page":"speed","name":"Fewer effects","does":"Turns off shadows, blur, glow and waves. Strong hides particles too.","opts":["choice|Level|Light,Strong"]},{"id":"menukey","page":"settings","name":"Open and close Zeko","section":"Keys","does":"Works in first person and in the Roblox menu too.","opts":["key|Key|RightShift"],"fixed":true},{"id":"barskey","page":"settings","name":"Hide the bars","section":"Keys","does":"Hides the pill, the car buttons and everything else on the screen. Press again to show it.","opts":["key|Key|RightAlt"],"fixed":true},{"id":"freemouse","page":"settings","name":"Free the mouse","section":"Keys","does":"For games that lock your mouse: now you can click the buttons on the screen. Press again to play on.","opts":["key|Key|LeftAlt","choice|Key mode|Press,Hold"],"fixed":true},{"id":"wheelkey","page":"settings","name":"Slot wheel","section":"Keys","does":"Hold it and point at one of your looks.","opts":["key|Key|RightBracket"],"fixed":true},{"id":"allkeys","page":"settings","name":"All keys","section":"Keys","does":"Every key of Zeko. Click one to change it.","opts":["keys|Keys|keys"],"fixed":true},{"id":"afk","page":"settings","name":"Anti-AFK","section":"Playing","does":"Roblox won't kick you for standing still.","opts":[]},{"id":"stayon","page":"settings","name":"Stay on","section":"Playing","does":"Zeko starts again when a game moves you to another server.","opts":[],"on":true}]}]==])
for _, g in D.games do if g.game == game.GameId then
	for i, p in D.pages do if p.id == "home" then table.insert(D.pages, i + 1, g.page) break end end
	for _, f in g.features do D.features[#D.features + 1] = f end
end end
local genv = getgenv()
if genv.Zeko then pcall(genv.Zeko.stop) end
local ROOT, alive, conns = "Zeko/", true, {}
local function on(signal, f) local c = signal:Connect(f) conns[#conns + 1] = c return c end
for _, d in { "Zeko", "Zeko/walls", "Zeko/photos" } do pcall(makefolder, d) end
local function has(path) local ok, r = pcall(isfile, path) return ok and r end
local themes, walls, feats, PAGE = {}, {}, {}, {}
for _, t in D.themes do themes[t.id] = t end
for _, w in D.walls do walls[w.id] = w end
for _, f in D.features do
	feats[f.id] = f
	if f.page == "appearance" then PAGE[#PAGE + 1] = f.id end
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
local S = { on = {}, val = {}, slots = { false, false, false, false, false }, at = {}, per = {}, fav = {}, moved = false, page = "appearance", open = "slots", edit = false }
do
	local ok, saved = pcall(function() return Http:JSONDecode(readfile(ROOT .. "look.json")) end)
	if ok and type(saved) == "table" then for k in S do if type(saved[k]) == type(S[k]) or saved[k] ~= nil and (k == "open" or k == "edit") then S[k] = saved[k] end end S.pos, S.pill = saved.pos, saved.pill end
	for i = 1, 5 do if type(S.slots[i]) ~= "table" then S.slots[i] = false end end
	if S.edit and not S.slots[S.edit.i] then S.edit = false end
	if not S.moved then
		local function up(t) for _, id in { "farm", "macros", "delivery" } do for i = 0, 8 do t[id .. "." .. i] = if i == 0 then nil else t[id .. "." .. i + 1] end end end
		up(S.val)
		for _, g in S.per do if type(g) == "table" and type(g.val) == "table" then up(g.val) end end
		S.moved = true
	end
	local GAME, SAME = tostring(game.GameId), { appearance = true, settings = true, home = true }
	local function each(what) for id, f in feats do if not SAME[f.page] and id ~= "sensitivity" then what(id, f) end end end
	local mine = S.per[GAME]
	if type(mine) == "table" and mine[1] ~= nil then mine = { mouse = mine } S.per[GAME] = mine end
	if S.on.profiles ~= false and type(mine) == "table" and type(mine.on) == "table" and type(mine.val) == "table" then
		each(function(id, f)
			S.on[id] = mine.on[id]
			for i, o in f.o do if o.type ~= "key" then local k = id .. "." .. i - 1 S.val[k] = mine.val[k] end end
		end)
	elseif S.on.profiles ~= false then
		each(function(id, f) if f.page == "vehicle" or f.page == "farm" or id == "macros" or f.page == "drivingempire" then S.on[id] = nil end end)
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
local rgb, WHITE, BLACK = Color3.fromRGB, Color3.new(1, 1, 1), Color3.new(0, 0, 0)
local function mix(a, b, k) return a:Lerp(b, 1 - k) end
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
	L.line = t.line == true and not glass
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
		if readable then dark = math.max(dark, 0.4) end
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
apply()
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
local function alphas(...)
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
	if mode == "row" or f:IsA("GuiButton") then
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
		soft.Enabled, soft.Transparency = L.op < 0.7 and c.R * 0.3 + c.G * 0.59 + c.B * 0.11 > 0.4, 1 - (1 - L.op) * 0.95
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
	Run.RenderStepped:Wait()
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
local gui = make("ScreenGui", nil, { Name = "Zeko", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 200, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
local veil = make("CanvasGroup", gui, { Size = UDim2.fromScale(1, 1), Visible = false })
local stage = make("Frame", gui, { AnchorPoint = Vector2.new(0.5, 0.5), Active = true })
local stageScale = make("UIScale", stage)
make("TextButton", stage, { Modal = true, Size = px(0, 0) })
local big, grow, lift, shift = false, 1, 0, 0
local winW, winH, scale = 900, 640, 1
local spriteFile = ROOT .. "icons-" .. D.sprite .. ".png"
pcall(function() writefile(spriteFile, (base64decode or crypt and (crypt.base64decode or crypt.base64 and crypt.base64.decode) or base64_decode)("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")) end)
local gotSprite, sprite = pcall(function() return getcustomasset(spriteFile) end)
if not gotSprite then sprite = "" warn("Zeko: this executor can't show pictures from files.") end
local function icon(parent, n, size, props)
	local i = make("ImageLabel", parent, { Image = sprite, ImageRectSize = Vector2.new(D.cell, D.cell), ImageRectOffset = Vector2.new(D.cell * ((n - 1) % D.across), D.cell * ((n - 1) // D.across)), Size = px(size, size), ZIndex = 2 })
	for k, x in props or {} do i[k] = x end
	return i
end
local function home()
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
do
	local now
	local function lay(x) body.Position, body.Size = px(x + 6, 14), dim(1, -x - 20, 1, -26) end
	bind(function()
		local away = L.hide
		column = away and 9 or L.icons and 78 or 60 + 130 * L.ts
		side.Size = dim(0, column - 18, 1, -18)
		side.BackgroundColor3, side.BackgroundTransparency = L.glass and L.bg or L.line and BLACK or mix(L.bg, BLACK, 0.72), 1 - (L.glass and 0.58 or L.line and 1 or 0.5) * L.op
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
do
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
	local ok, r = pcall(request or http_request or http and http.request or syn and syn.request, { Url = words, Method = "GET" })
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
	local ok = pcall(function() makefolder("Zeko/removed") writefile("Zeko/removed/" .. file:match("([^/]+)$"), readfile(file)) delfile(file) end)
	if not ok or has(file) then return say("Not removed. Try again.") end
	scan()
	if S.val["wallpaper.0"] == id then put("wallpaper", 0, "auto") S.on.autocolor = false end
	local used = {}
	for i, l in S.slots do if l and l.v["wallpaper.0"] == id then l.v["wallpaper.0"], l.o.autocolor, l.c = "auto", false, slotOwn(l) used[#used + 1] = i end end
	if #used > 0 then say("Slot " .. table.concat(used, ", ") .. " used that photo. It uses its theme now.") end
	done()
end
local order = 0
local function nextOrder() order += 1 return order end
local soon = 0
local function show(p) soon += 1 local me = soon task.delay(p and 0.11 or 0.06, function() if alive and me == soon and p ~= peek then peek = p apply() end end) end
local function innerWidth() return winW - column - 20 - 24 end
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
	text(parent, 14, "normal", "ink", { Text = "Drop a picture in your executor's folder workspace > Zeko > photos. It shows up by itself.", TextWrapped = true, Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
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
local function changed(id, i) if not isOn(id) and not feats[id].fixed and not act.tap[id] and not act.direct(id) and not act.clash(id) then S.on[id] = true act.turned(id) end save() apply() if id == "anim" and i < 2 then playOpen() end end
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
			L.hold = f.id == "size" and i == 0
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
		if no then S.open = id save() redraw() return say(no) end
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
	for _, o in f.o do if o.type == "key" and f.page == "settings" then
		local b, word = chip(top, "", { mode = function() return L.listen == f.id and "acc" or "soft" end, pad = 14 }, function() act.listen(f.id) end)
		b.AnchorPoint, b.Position, b.ZIndex = Vector2.new(1, 0.5), dim(1, -9, 0.5, 0), 3
		bind(function() word.Text = act.keyName(f.id) end)
	elseif o.type == "key" then
		local k = make("Frame", top, { AnchorPoint = Vector2.new(1, 0.5), Position = dim(1, f.id == "alloff" and -26 - 70 * L.ts or -72, 0.5, 0), Size = px(0, 24), AutomaticSize = AUTO.X })
		local mode = function() return act.active(f.id) and "acc" or "soft" end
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
	for i, o in f.o do if o.type == "key" and f.page == "settings" then continue end local s = special[o.source == "themes" and "themes" or o.source == "walls" and "walls" or o.type] if s then s(opts) else control(opts, f, i - 1, o) end end
end
function redraw()
	local y = rows.CanvasPosition
	for _, c in rows:GetChildren() do if c:IsA("GuiObject") then c:Destroy() end end
	table.clear(rowBinds)
	into, order = rowBinds, 0
	local page
	for _, p in D.pages do if p.id == S.page then page = p end end
	if not page then
		for _, p in D.pages do if p.id == "appearance" then page = p end end
		S.page = page.id
		for _, f in binds do f() end
	end
	title.Text = query ~= "" and "Search" or page.name
	local n, q, part = 0, query:lower(), nil
	do
		for _, f in D.features do if q == "" and f.page == S.page or q ~= "" and (f.name .. " " .. f.does):lower():find(q, 1, true) then
			n += 1
			if q == "" and f.section and f.section ~= part then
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
local shut
do
	local mark = icon(side, D.logo, 22)
	local name = text(side, 17, "semi", "ink", { Text = "Zeko", Position = px(44, 8), Size = dim(1, -50, 0, 38), ZIndex = 2 })
	bind(function()
		mark.ImageColor3, name.Visible = L.ink, not L.icons
		mark.Position = L.icons and dim(0.5, -11, 0, 16) or px(15, 16)
	end)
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
		if not here() then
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
	local w, h = pill.AbsoluteSize.X / 2 + 6, 18 * L.ui + 6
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
	Run.RenderStepped:Wait()
	if not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then return end
	local m = UIS:GetMouseLocation()
	pillGrab = { m.X, m.Y, pill.Position.X.Offset, pill.Position.Y.Offset }
end)
function dragPill(m)
	local x, y = m.X - pillGrab[1], m.Y - pillGrab[2]
	if not pillMoved and x * x + y * y < 25 then return end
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
	pill.Visible = x and not hidden and not L.bare
	if x and hidden then say(act.keyName("menukey") .. " opens Zeko.") end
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
;(function()
local Players, CAS = game:GetService("Players"), game:GetService("ContextActionService")
local player, NAME = Players.LocalPlayer, Http:GenerateGUID(false)
local function down(k) return UIS:IsKeyDown(Enum.KeyCode[k]) end
local function ease(dt, speed) return 1 - math.exp(-dt * speed) end
local function root() local c = player.Character return c and c:FindFirstChild("HumanoidRootPart") end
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
local KEY, RUN, running, tried = {}, {}, {}, {}
for _, f in D.features do for i, o in f.o do if o.type == "key" then KEY[f.id] = i - 1 end end end
local TAKEN = { W = 1, A = 1, S = 1, D = 1, Q = 1, E = 1, Space = 1, LeftShift = 1, Return = 1, Backspace = 1, Escape = 1, LeftMeta = 1, RightMeta = 1, LeftControl = 1, Up = 1, Down = 1, Left = 1, Right = 1, Unknown = 1 }
local function code(id) return Enum.KeyCode[val(id, KEY[id])] end
local function holds(id) local o = feats[id].o[KEY[id] + 2] return o ~= nil and o.name == "Key mode" and val(id, KEY[id] + 1) == "Hold" end
local MAC = select(2, pcall(function() return UIS:GetPlatform() == Enum.Platform.OSX end)) == true
local NICE = { LeftShift = "Shift", RightShift = "Right Shift", LeftAlt = MAC and "Left Option" or "Left Alt", RightAlt = MAC and "Right Option" or "Right Alt" }
local function word(k)
	if NICE[k.Name] then return NICE[k.Name] end
	local ok, s = pcall(UIS.GetStringForKeyCode, UIS, k)
	return ok and s:match("^%S+$") and s:upper() or k.Name
end
act.code = code
function act.keyName(id) return L.listen == id and "Press a key" or word(code(id)) end
act.tap, act.armed = {}, {}
function act.ready(id) return isOn(id) or act.armed[id] == true end
function act.active(id) return running[id] ~= nil and (running[id] == "Click" or act.ready(id)) end
function act.direct(id) return feats[id] ~= nil and RUN[id] ~= nil and not RUN[id].once and not KEY[id] end
function act.stopped(id)
	if not running[id] then return end
	running[id] = nil
	if S.on[id] and act.direct(id) then S.on[id] = false save() if not isShut then redraw() end end
	runBinds()
end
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
function act.clash(id, k)
	if not KEY[id] then return end
	k = k or code(id)
	local car, own = act.tap[id], feats[id].page == "settings"
	for other in KEY do if other ~= id and not (act.twin and act.twin[id] == other) and code(other) == k and (feats[other].page == "settings" or own and (act.tap[other] or act.ready(other)) or not own and act.tap[other] == car and (car or act.ready(other))) then return word(k) .. " is already used by " .. feats[other].name .. ". Try another key." end end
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
	L.listen, tried[id] = nil, true
	put(id, KEY[id], k.Name)
	save()
	runBinds()
	return true
end
function act.turned(id)
	if act.direct(id) then
		if not isOn(id) then return stop(id) end
		if start(id, "Click") then say(feats[id].name .. " is on.") else S.on[id] = false end
		return
	end
	if not KEY[id] then return end
	if not isOn(id) then return stop(id) end
	say(feats[id].name .. " is ready. " .. (holds(id) and "Hold " or "Press ") .. act.keyName(id) .. " to use it.")
end
local function mine(id, k)
	if feats[id].page == "settings" then return true end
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
local settle, lastView, lastFar, body, bodyOf, ray = nil, nil, nil, {}, nil, RaycastParams.new()
local pass, passAt = {}, 0
ray.FilterType, ray.RespectCanCollide = Enum.RaycastFilterType.Exclude, true
function parts.view()
	local view = isOn("view") and val("view", 0) or nil
	local far, cam = val("view", 1), workspace.CurrentCamera
	if view ~= lastView or view and far ~= lastFar then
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
	act.steady = close > 1.01 and close or nil
end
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
;(function()
local Players, Mode = game:GetService("Players"), Enum.HumanoidStateType
local player, hold = Players.LocalPlayer, act.hold
local MOVES = { speed = true, jump = true, fly = true, noclip = true }
for id in MOVES do S.on[id] = nil end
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
	local early = workspace.Gravity / 30
	hold(h, "JumpPower", is and power and math.sqrt(early ^ 2 + 2 * workspace.Gravity * val("jump", 2)) - early or nil)
	hold(h, "JumpHeight", is and not power and val("jump", 2) or nil)
end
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
	if val("fly", 3) == "Superhero" and wing.speed.Magnitude > 6 then
		local dir = wing.speed.Unit
		local chest = dir * dir.Y - Vector3.yAxis
		if chest.Magnitude < 0.1 then chest = look.Magnitude > 0.05 and look or wing.r.CFrame.LookVector end
		wing.turn = CFrame.lookAt(Vector3.zero, chest, dir)
	elseif not still and look.Magnitude > 0.05 then wing.turn = CFrame.lookAt(Vector3.zero, look) * CFrame.Angles(math.rad(-20 * math.clamp(z, 0, 1)), 0, 0) end
	if wing.method == "Normal" then wing.face.CFrame = wing.turn end
end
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
;(function()
local Players, Mode = game:GetService("Players"), Enum.HumanoidStateType
local player, P = Players.LocalPlayer, act.player
for _, id in { "water", "antivoid", "nofall", "shield", "airwalk", "clicktp", "back" } do S.on[id] = nil end
local steps, broken = {}, {}
local UP, FLAT = Vector3.yAxis, Vector3.new(1, 0, 1)
local ray, solidRay = RaycastParams.new(), RaycastParams.new()
ray.IgnoreWater, solidRay.RespectCanCollide = false, true
local function feet(h, r) return h.HipHeight + r.Size.Y / 2 end
local function free(h, r) return not P.flying() and not h.SeatPart and not r.Anchored end
local function wallAhead(r, move) return move.Magnitude > 0.001 and workspace:Blockcast(r.CFrame, Vector3.new(1.6, 2, 0.8), move + move.Unit * 0.7, solidRay) end
local function slide(r, v, dt)
	if P.active("noclip") then return v end
	local brake = math.max(dt * 2, 1 / 30)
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
local rushing, owed, wasAt, took = false, 0, nil, 0
function steps.speed(dt, h, r)
	local how = h and P.active("speed") and free(h, r) and not h.PlatformStand and val("speed", 3)
	local moving = how == "Velocity" and h.MoveDirection.Magnitude > 0.05
	if rushing and not moving and r then r.AssemblyLinearVelocity *= UP end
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
			owed = went > due * 0.3 and math.clamp(owed + due - went, 0, want * 0.03) or 0
		end
		wasAt, took = r.Position, dt
		local to = slide(r, h.MoveDirection * (want + math.min(owed / dt, want)), dt)
		r.AssemblyLinearVelocity = Vector3.new(to.X, r.AssemblyLinearVelocity.Y, to.Z)
	end
end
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
	local turn, float = r.CFrame.Rotation:Lerp(w.turn, 1 - math.exp(-dt * 12)), UP * workspace.Gravity * dt / 2
	local move = w.method == "CFrame" and speed * dt or Vector3.zero
	r.CFrame = CFrame.new(r.Position + move) * turn
	r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = w.method == "Velocity" and speed + float or float, Vector3.zero
end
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
	if h:GetState() == Mode.Swimming then
		r.CFrame += UP * math.max(y + feet(h, r) - r.Position.Y, 0)
		h:ChangeState(Mode.GettingUp)
	end
end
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
	task.spawn(function()
		for i, p in workspace:GetDescendants() do
			if not shielding then return end
			guard(p)
			if i % 3000 == 0 then task.wait() end
		end
	end)
end
on(workspace.DescendantAdded, function(p) if shielding then task.defer(function() if shielding and p.Parent then guard(p) end end) end end)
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
local function travel(cf)
	local h, r = P.me()
	if not h then return end
	if h.SeatPart then return say("Stand up first.") end
	task.spawn(function()
		if workspace.StreamingEnabled and (cf.Position - r.Position).Magnitude > 200 then pcall(player.RequestStreamAroundAsync, player, cf.Position, 3) end
		if not r.Parent then return end
		level = nil
		r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
		r.CFrame = cf
	end)
	return true
end
on(UIS.InputBegan, function(input, taken)
	if taken or input.UserInputType ~= Enum.UserInputType.MouseButton1 or not P.active("clicktp") then return end
	Run.RenderStepped:Wait()
	local h, r = P.me()
	local cam, at = workspace.CurrentCamera, UIS:GetMouseLocation()
	if not h or not cam then return end
	local look = cam:ViewportPointToRay(at.X, at.Y)
	local hit = workspace:Raycast(look.Origin, look.Direction * 5000, solidRay)
	if not hit then return say("Nothing there to stand on.") end
	local up = hit.Normal.Y > 0.5 and feet(h, r) + 0.2 or 0
	travel(CFrame.new(hit.Position + UP * up + (up == 0 and hit.Normal * 2.5 or Vector3.zero)) * r.CFrame.Rotation)
end)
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
	task.wait(0.5)
	if player.Character == c then travel(grave) end
end)
if player.Character then task.spawn(life, player.Character) end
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
act.off = {}
do local ok, err = pcall(function()
act.hud = make("Frame", gui, { Size = UDim2.fromScale(1, 1), ZIndex = 0 })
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
local function part(id, run, off)
	local was = false
	act.camera.parts[id] = function(dt)
		if isOn(id) then run(dt, not was) was = true elseif was then was = false release(id) if off then off() end end
	end
	table.insert(act.camera.order, id)
end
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
local Players, V, Gui = game:GetService("Players"), game:GetService("VirtualInputManager"), game:GetService("GuiService")
local player, hold, base, active = Players.LocalPlayer, act.hold, act.base, act.active
local parts, order = act.camera.parts, act.camera.order
local function add(id, f) parts[id] = f order[#order + 1] = id end
for _, id in { "autowalk", "autoclick" } do S.on[id] = nil end
local function me()
	local c = player.Character
	local h = c and c:FindFirstChildOfClass("Humanoid")
	if h and h.Health > 0 then return h end
end
local function down(k) return UIS:IsKeyDown(Enum.KeyCode[k]) end
local function menus() return not isShut or wheel.Visible or Gui.MenuIsOpen end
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
	if not active("shiftlock") or menus() or active("freemouse") or act.camera.flying() then return free() end
	local h, cam = me(), workspace.CurrentCamera
	locked = true
	UIS.MouseBehavior = Enum.MouseBehavior.LockCenter
	hold(Set, "RotationType", Enum.RotationType.CameraRelative)
	if h then hold(h, "CameraOffset", (cam.CFrame.Position - cam.Focus.Position).Magnitude > 1 and Vector3.new(1.75, 0, 0) or nil) end
end)
local clear, way = false, Vector3.new(0, 0, -1)
act.run.autowalk = { start = function() clear = false end, stop = function() end }
add("autowalk", function()
	if not active("autowalk") then return end
	local typing = UIS:GetFocusedTextBox() ~= nil
	local touched = not typing and (down("W") or down("S") or down("Up") or down("Down"))
	if not touched then clear = true elseif clear and not act.camera.flying() then act.stopped("autowalk") return say("Auto walk stopped.") end
	local h, cam = me(), workspace.CurrentCamera
	if not h then return end
	if not act.camera.flying() then
		local side = typing and 0 or (down("D") and 1 or 0) - (down("A") and 1 or 0)
		local _, yaw = cam.CFrame:ToEulerAnglesYXZ()
		way = CFrame.Angles(0, yaw, 0):VectorToWorldSpace(Vector3.new(side, 0, -1).Unit)
	end
	h:Move(way)
end)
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
local function onButton(m, onGame)
	local ok, all = pcall(function() return Core:GetGuiObjectsAtPosition(m.X, m.Y - INSET) end)
	for _, o in ok and all or {} do if (o:IsA("GuiButton") or o:IsA("TextBox")) and not (onGame and o:FindFirstAncestor("AdGuiInteractivityControls")) then return true end end
	for b in clicks do if b.Parent and under(b, m) and shown(b, m, gui) then return true end end
	return under(pill, m) and pill.Visible
end
act.clicks = { robux = robux, onButton = onButton, menus = menus }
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
local OWN = { appearance = true, settings = true, home = true }
function act.star(parent, f, props)
	if f.page == "home" or not feats[f.id] then return end
	local b = make("TextButton", parent, { Size = px(30, 36), ZIndex = 4 })
	for k, x in props or {} do b[k] = x end
	local pic = icon(b, D.icon.star, 17, { Position = dim(0.5, -8.5, 0.5, -8.5) })
	local function pinned() return table.find(S.fav, f.id) end
	local over = props ~= nil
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
function act.allOff()
	local n = 0
	for _, f in D.features do
		if not OWN[f.page] and not f.fixed and f.id ~= "cardock" then
			if act.tap[f.id] then
				if act.active(f.id) then act.halt(f.id) n += 1 end
				if act.wanted and act.wanted[f.id] then act.wanted[f.id] = nil n += 1 end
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
local kit = act.kit
local Light, Terrain = game:GetService("Lighting"), workspace.Terrain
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
		kit.release("presets")
		looked = 0
		return
	end
	for _ = 1, math.min(200, #list_) do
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
local parts, order = act.camera.parts, act.camera.order
local function float(id, x, y, size)
	local f = make("Frame", act.hud, { AnchorPoint = Vector2.new(0.5, 0.5), AutomaticSize = AUTO.XY, Visible = false, ZIndex = 0 })
	local scale, grab = make("UIScale", f), nil
	local function put_()
		local p = S.at[id]
		if type(p) ~= "table" or type(p[1]) ~= "number" or type(p[2]) ~= "number" then p = { x, y } end
		local w, h = f.AbsoluteSize.X / 2 + 10, f.AbsoluteSize.Y / 2 + 10
		f.Position = px(math.clamp(p[1] * view.X, w, math.max(w, view.X - w)), math.clamp(p[2] * view.Y, h, math.max(h, view.Y - h)))
	end
	on(f:GetPropertyChangedSignal("AbsoluteSize"), put_)
	f.InputBegan:Connect(function(input)
		if isShut or input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
		Run.RenderStepped:Wait()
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
local aim = make("Frame", act.hud, { Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 0 })
cross(aim)
bind(function() aim.Visible = isOn("crosshair") end)
function special.preview(parent)
	local f = make("Frame", parent, { Size = dim(1, 0, 0, 84), LayoutOrder = nextOrder() })
	surface(f, 0.55, "box")
	cross(f)
end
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
		bind(function() n.Size = dim(0, 30 * L.ts, 1, 0) end)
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
do
	local f, follow = float("keysview", 0.09, 0.82, function() return val("keysview", 1) / 100 end)
	local box = make("Frame", f, { Size = px(130, 130) })
	local pressed, mine, keys = {}, {}, {}
	into = mine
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
		local typing, new = UIS:GetFocusedTextBox() ~= nil, false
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
local UIS_, Gui = UIS, game:GetService("GuiService")
local FREE = Enum.MouseBehavior.Default
local held = {}
local function take(prop, want)
	local h, now = held[prop], UIS_[prop]
	if not h then h = { base = now, n = 0, at = os.clock() } held[prop] = h elseif now ~= h.want then h.base, h.n, h.at = now, h.n + 1, os.clock() end
	h.want = want
	if now ~= want then UIS_[prop] = want end
end
local function give(prop)
	local h = held[prop]
	held[prop] = nil
	if h and UIS_[prop] == h.want and (h.n <= 5 or os.clock() - h.at < 0.3) then UIS_[prop] = h.base end
end
act.run.menukey = { once = function() shut(not isShut) end }
act.run.wheelkey = { once = function() openWheel(true) end }
function act.bars()
	act.hud.Visible = not L.bare and not Gui.MenuIsOpen
	pill.Visible = isShut and not L.bare and val("anim", 2) ~= "Hidden"
end
act.run.barskey = { once = function()
	L.bare = not L.bare
	act.bars()
	say(L.bare and "Everything on the screen is hidden. " .. act.keyName("barskey") .. " brings it back." or "Everything is back on the screen.")
end }
on(Gui.MenuOpened, act.bars)
on(Gui.MenuClosed, act.bars)
act.run.freemouse = { start = function() end, stop = function() end }
local modal = make("TextButton", gui, { Modal = true, Size = px(0, 0), Visible = false })
local function mine() return not isShut or wheel.Visible or act.active("freemouse") end
local function mouse()
	local is = mine()
	modal.Visible = is
	if not is then return give("MouseBehavior") end
	if act.camera.flying() then return end
	if UIS_.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition then return end
	take("MouseBehavior", FREE)
end
local COLOURS = { White = WHITE, Green = rgb(70, 255, 110), Red = rgb(255, 60, 60) }
local cur = make("Frame", gui, { Visible = false, ZIndex = 90 })
local shapes = {}
do
	local arrow = make("Frame", cur, {})
	for _, d in { { -1, 0 }, { 1, 0 }, { 0, -1 }, { 0, 1 }, { 0, 0 } } do
		local top = d[1] == 0 and d[2] == 0
		local i = icon(arrow, D.icon.pointer, 26, { Position = px(-5 + d[1], -3 + d[2]), ZIndex = top and 2 or 1, ImageColor3 = BLACK, ImageTransparency = top and 0 or 0.5 })
		if top then shapes.top = i end
	end
	shapes.Arrow = arrow
	local function round(name, size, line)
		local f = make("Frame", cur, { AnchorPoint = Vector2.new(0.5, 0.5), Size = px(size, size) })
		corner(f, FULL)
		shapes[name] = f
		return f, make("UIStroke", f, { Name = "Aim", Thickness = line })
	end
	local dot, edge = round("Dot", 9, 1)
	edge.Color, edge.Transparency = BLACK, 0.45
	dot.BackgroundTransparency = 0
	local _, ring = round("Ring", 18, 2)
	local mid = round("Middle", 3, 0)
	mid.BackgroundTransparency = 0
	local zoom = make("UIScale", cur)
	bind(function()
		local shape, c = val("cursor", 0), COLOURS[val("cursor", 2)] or L.acc
		shapes.Arrow.Visible, dot.Visible, shapes.Ring.Visible, mid.Visible = shape == "Arrow", shape == "Dot", shape == "Ring", shape == "Ring"
		shapes.top.ImageColor3, dot.BackgroundColor3, ring.Color, mid.BackgroundColor3 = c, c, c, c
		zoom.Scale = val("cursor", 1) / 100
	end)
end
local focused = true
on(UIS_.WindowFocused, function() focused = true end)
on(UIS_.WindowFocusReleased, function() focused = false end)
local OVER = Enum.OverrideMouseIconBehavior
local strong = pcall(function() UIS_.OverrideMouseIconBehavior = UIS_.OverrideMouseIconBehavior end)
local function picture_(want)
	if not strong then if want == nil then give("MouseIconEnabled") else take("MouseIconEnabled", want) end return end
	local to = want == nil and OVER.None or want and OVER.ForceShow or OVER.ForceHide
	if UIS_.OverrideMouseIconBehavior ~= to then UIS_.OverrideMouseIconBehavior = to end
end
local function pointer()
	local is = mine()
	local show = isOn("cursor") and focused and not Gui.MenuIsOpen and not act.clicks.robux()
	cur.Visible = show
	if show then
		local m = UIS_:GetMouseLocation()
		cur.Position = px(m.X, m.Y)
		picture_(false)
	elseif is then
		picture_(true)
	else
		picture_(nil)
	end
end
local NAME = Http:GenerateGUID(false)
local function step() mouse() pointer() end
Run:BindToRenderStep(NAME, Enum.RenderPriority.Last.Value + 5, step)
on(Run.Heartbeat, step)
local tries = 0
on(Run.RenderStepped, function() tries = 0 end)
on(UIS_:GetPropertyChangedSignal("MouseBehavior"), function() if tries < 8 and mine() then tries += 1 mouse() end end)
act.off[#act.off + 1] = function() Run:UnbindFromRenderStep(NAME) give("MouseBehavior") picture_(nil) end
function special.keys(parent)
	for _, p in D.pages do
		local head, side, pair = false, 0, nil
		for _, f in D.features do if f.page == p.id and p.id ~= "settings" then for _, o in f.o do if o.type == "key" then
			if not head then
				head = true
				text(parent, 13, "medium", "dim", { Text = p.name, Size = dim(1, 0, 0, 22), LayoutOrder = nextOrder() })
			end
			if side == 0 then pair = make("Frame", parent, { Size = dim(1, 0, 0, 38), LayoutOrder = nextOrder() }) end
			local line = make("Frame", pair, { Position = dim(side * 0.5, side * 10, 0, 0), Size = dim(0.5, -10, 1, 0) })
			side = 1 - side
			text(line, 14, "normal", "ink", { Text = f.name, Size = dim(1, -96, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd })
			local b, word = chip(line, "", { mode = function() return L.listen == f.id and "acc" or "soft" end, pad = 16 }, function() act.listen(f.id) end)
			b.AnchorPoint, b.Position = Vector2.new(1, 0), UDim2.fromScale(1, 0)
			bind(function() word.Text = act.keyName(f.id) end)
		end end end end
	end
end
local QUEUE = queue_on_teleport or queueonteleport or syn and syn.queue_on_teleport or fluxus and fluxus.queue_on_teleport
local AGAIN = [[
if not game:IsLoaded() then game.Loaded:Wait() end
while not (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.X > 10 and game:GetService("Players").LocalPlayer) do task.wait(0.2) end
task.wait(3)
if getgenv().Zeko then return end
getgenv().ZekoAuto = true
pcall(function() loadstring(game:HttpGet("https://raw.githubusercontent.com/AFG-Master/zeko-script/main/loader.lua"))() end)
getgenv().ZekoAuto = nil
]]
on(game:GetService("Players").LocalPlayer.OnTeleport, function(state)
	if state == Enum.TeleportState.Failed or not QUEUE or genv.ZekoQueued or not isOn("stayon") then return end
	genv.ZekoQueued = true
	pcall(QUEUE, AGAIN)
end)
local turned = act.turned
function act.turned(id)
	if id == "stayon" and isOn(id) and not QUEUE then S.on.stayon = false return say("This executor can't do that.") end
	return turned(id)
end
act.stay = { code = AGAIN, can = QUEUE ~= nil }
end) into = binds if not ok then warn("Zeko page settings.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
local Players, V, CAS = game:GetService("Players"), game:GetService("VirtualInputManager"), game:GetService("ContextActionService")
local player, active, FLAT = Players.LocalPlayer, act.active, Vector3.new(1, 0, 1)
local ALL = { "carfly", "roadster", "cartrick", "carboost", "carnitro", "speedhold", "carbrake", "carsharp", "carcorner", "cargrip", "unstuck", "seatlock", "carwalls", "cardash", "carrec", "autopilot", "carmark", "donut", "wheelie", "twowheels", "cardance" }
for _, id in { "carfly", "roadster", "cartrick", "carboost", "carnitro", "speedhold", "carbrake", "unstuck", "carwalls", "carrec", "autopilot", "carmark", "donut", "wheelie", "twowheels", "cardance", "carhop", "corkscrew" } do S.on[id], act.tap[id] = nil, true end
local Car = { steps = {}, broken = {} }
act.car = Car
local function flat(v, other) local f = v * FLAT return f.Magnitude > 0.01 and f.Unit or other or Vector3.new(0, 0, -1) end
local function soft(dt, k) return 1 - math.exp(-dt * k) end
local function down(k) return UIS:IsKeyDown(Enum.KeyCode[k]) end
local function still() return UIS:GetFocusedTextBox() ~= nil or act.camera.flying() ~= nil end
local function keys()
	if still() then return 0, 0, 0 end
	local function one(a, b) return (down(a) or b and down(b)) and 1 or 0 end
	return one("W", "Up") - one("S", "Down"), one("D", "Right") - one("A", "Left"), one("E") - one("Q")
end
local car, seenAt = nil, 0
local ray, dry, touch = RaycastParams.new(), RaycastParams.new(), OverlapParams.new()
ray.RespectCanCollide, dry.RespectCanCollide, touch.RespectCanCollide, dry.IgnoreWater = true, true, true, true
local function mine(root)
	if not isnetworkowner or root.ReceiveAge == 0 and not root.Anchored then return true end
	local ok, r = pcall(isnetworkowner, root)
	return not ok or r
end
local function rider(p)
	local m = p:FindFirstAncestorOfClass("Model")
	while m do local who = Players:GetPlayerFromCharacter(m) if who then return who end m = m:FindFirstAncestorOfClass("Model") end
end
local function around(parts, frame)
	local low, high = Vector3.one * math.huge, Vector3.one * -math.huge
	for _, p in parts do
		local cf, z = frame:ToObjectSpace(p.CFrame), p.Size / 2
		local x, y, w = cf.RightVector * z.X, cf.UpVector * z.Y, cf.LookVector * z.Z
		local half = Vector3.new(math.abs(x.X) + math.abs(y.X) + math.abs(w.X), math.abs(x.Y) + math.abs(y.Y) + math.abs(w.Y), math.abs(x.Z) + math.abs(y.Z) + math.abs(w.Z))
		low, high = low:Min(cf.Position - half), high:Max(cf.Position + half)
	end
	return (low + high) / 2, high - low
end
local mount, mountAt = nil, 0
local function mounted(c, h, r)
	local root = r.AssemblyRootPart
	if not root then return end
	if mount and mount.root == root and mount.body == r and mount.part.Parent and os.clock() - mountAt < 0.5 then return mount.ok and mount.part end
	mountAt = os.clock()
	local parts, big = {}, nil
	for _, p in root:GetConnectedParts(true) do
		local own = p.Parent == c or p:FindFirstAncestorOfClass("Accessory") or p:FindFirstAncestorOfClass("Tool")
		if not own then
			local who = rider(p)
			if who and who ~= player then parts = {} big = nil break end
			parts[#parts + 1] = p
			if not big or p.Size.Magnitude > big.Size.Magnitude then big = p end
		end
	end
	local ok = false
	if big then
		local mid, size = around(parts, CFrame.new(r.Position))
		ok = size.Magnitude > 3.5 and (h.Sit or mid.Y < -0.8)
	end
	mount = { root = root, body = r, part = big or r, ok = ok }
	return ok and big
end
local AXES = { Vector3.xAxis, Vector3.yAxis, Vector3.zAxis, -Vector3.xAxis, -Vector3.yAxis, -Vector3.zAxis }
local function facing(root, face)
	local to = root.CFrame.Rotation:ToObjectSpace(face.CFrame.Rotation)
	local function near(v) local best for _, a in AXES do if not best or a:Dot(v) > best:Dot(v) then best = a end end return best end
	local look, up = near(to.LookVector), near(to.UpVector)
	if look:Dot(to.LookVector) > 0.85 and up:Dot(to.UpVector) > 0.7 and math.abs(look:Dot(up)) < 0.1 then return CFrame.lookAt(Vector3.zero, look, up) end
	return to
end
local MOVERS = { LinearVelocity = "Enabled", AngularVelocity = "Enabled", AlignPosition = "Enabled", AlignOrientation = "Enabled", VectorForce = "Enabled", Torque = "Enabled", LineForce = "Enabled", BodyVelocity = "MaxForce", BodyPosition = "MaxForce", BodyGyro = "MaxTorque", BodyAngularVelocity = "MaxTorque", BodyForce = "Force", BodyThrust = "Force" }
local carried
local function bodyRide(h, r, base, seat, why)
	if car and car.fixed and car.base == (base or r) and car.root == r and os.clock() - seenAt < 1 then return car end
	seenAt = os.clock()
	local all, movers, parts = {}, {}, {}
	for _, o in h.Parent:GetDescendants() do
		if o:IsA("BasePart") then all[#all + 1] = o if o.Parent == h.Parent then parts[#parts + 1] = o end elseif MOVERS[o.ClassName] then movers[#movers + 1] = o end
	end
	local mid, size = around(parts, r.CFrame)
	car = { fixed = true, why = why, chair = seat, base = base or r, face = r, turn = CFrame.identity, root = r, hum = h, all = all, loose = {}, movers = movers, minds = {}, offset = CFrame.new(mid), size = size, sits = seat ~= nil or base ~= nil or h.Sit }
	local skip = { h.Parent, workspace.CurrentCamera }
	ray.FilterDescendantsInstances, touch.FilterDescendantsInstances, dry.FilterDescendantsInstances = skip, skip, skip
	return car
end
local function chairOf(seat)
	local best, up = seat, seat.Parent
	while up and up ~= workspace and up:IsA("Model") do
		local n = 0
		for _, o in up:GetDescendants() do if o:IsA("Humanoid") then return best elseif o:IsA("BasePart") then n += 1 elseif o:IsA("Seat") or o:IsA("VehicleSeat") then if o ~= seat then return best end end end
		if n > 150 or up:GetExtentsSize().Magnitude > 22 then break end
		best, up = up, up.Parent
	end
	return best
end
local KEEP = { "SpecialMesh", "BlockMesh", "CylinderMesh", "Decal", "Texture", "SurfaceAppearance", "PointLight", "SpotLight", "SurfaceLight" }
local function take(c)
	local from, hidden = chairOf(c.chair), c.hidden
	local list_ = from:IsA("BasePart") and { from } or {}
	for _, o in from:GetDescendants() do if o:IsA("BasePart") then list_[#list_ + 1] = o end end
	local box = make("Model", workspace.CurrentCamera, { Name = "ZekoChair" })
	c.copy = box
	local mine_ = {}
	for _, p in list_ do
		local was = p.Archivable
		p.Archivable = true
		local n = p:Clone()
		p.Archivable = was
		if n:IsA("Seat") or n:IsA("VehicleSeat") then
			local plain = make("Part", nil, { Size = n.Size, CFrame = n.CFrame, Color = n.Color, Material = n.Material, Transparency = n.Transparency })
			for _, k in n:GetChildren() do k.Parent = plain end
			n:Destroy()
			n = plain
		end
		for _, k in n:GetDescendants() do if k.Parent and not table.find(KEEP, k.ClassName) then k:Destroy() end end
		n.CanCollide, n.CanTouch, n.CanQuery, n.Massless, n.Anchored = false, false, false, true, false
		n.CFrame = c.root.CFrame * c.sat:ToObjectSpace(p.CFrame)
		n.Parent = box
		make("WeldConstraint", n, { Part0 = c.root, Part1 = n })
		mine_[#mine_ + 1] = n
		hidden[#hidden + 1] = { p, p.LocalTransparencyModifier, p.CanCollide, p.CanTouch }
		p.LocalTransparencyModifier, p.CanCollide, p.CanTouch = 1, false, false
		for _, k in p:GetDescendants() do if k:IsA("Decal") then hidden[#hidden + 1] = { k, k.LocalTransparencyModifier } k.LocalTransparencyModifier = 1 end end
	end
	for _, p in c.hum.Parent:GetChildren() do if p:IsA("BasePart") then mine_[#mine_ + 1] = p end end
	local mid, size = around(mine_, c.root.CFrame)
	c.offset, c.size = CFrame.new(mid), size
end
local function giveBack()
	local c = carried
	if not c then return end
	carried = nil
	if car == c then car = nil end
	if c.pose then pcall(c.pose.Stop, c.pose, 0.15) pcall(c.pose.Destroy, c.pose) end
	if c.copy then c.copy:Destroy() end
	local hidden = c.hidden or {}
	for i = #hidden, 1, -1 do
		local v = hidden[i]
		if v[1].Parent then v[1].LocalTransparencyModifier = v[2] if v[3] ~= nil then v[1].CanCollide, v[1].CanTouch = v[3], v[4] end end
	end
	if c.noSit and c.hum.Parent then pcall(c.hum.SetStateEnabled, c.hum, Enum.HumanoidStateType.Seated, true) end
end
local function pose(c)
	local a = c.hum.Parent:FindFirstChild("Animate")
	a = a and a:FindFirstChild("sit")
	a = a and a:FindFirstChildOfClass("Animation")
	local by = c.hum:FindFirstChildOfClass("Animator")
	if not a or not by then return end
	local ok, t = pcall(by.LoadAnimation, by, a)
	if ok then t.Priority, t.Looped, c.pose = Enum.AnimationPriority.Action4, true, t t:Play(0) end
end
local function free(c)
	if c.free then return true end
	local h, r = c.hum, c.root
	if not c.sat then
		c.sat, c.leftAt, carried = r.CFrame, os.clock(), c
		if h.SeatPart then h.Sit = false end
	end
	if h.SeatPart or r.AssemblyRootPart and r.AssemblyRootPart:FindFirstAncestorOfClass("Model") ~= h.Parent then
		if os.clock() - c.leftAt < 1.2 then if h.SeatPart then h.Sit = false h:ChangeState(Enum.HumanoidStateType.Jumping) end return nil end
		return false
	end
	if r.Anchored then r.Anchored = false end
	if h:GetStateEnabled(Enum.HumanoidStateType.Seated) then h:SetStateEnabled(Enum.HumanoidStateType.Seated, false) c.noSit = true end
	c.hidden = {}
	local skip = { h.Parent, workspace.CurrentCamera }
	if c.chair and c.chair.Parent then
		skip[#skip + 1] = chairOf(c.chair)
		if not c.chair.AssemblyRootPart.Anchored then
			for _, p in c.chair:GetConnectedParts(true) do
				if not rider(p) then skip[#skip + 1] = p c.hidden[#c.hidden + 1] = { p, p.LocalTransparencyModifier, p.CanCollide, p.CanTouch } p.CanCollide, p.CanTouch = false, false end
			end
		end
	end
	ray.FilterDescendantsInstances, touch.FilterDescendantsInstances, dry.FilterDescendantsInstances = skip, skip, skip
	r.CFrame, r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = c.sat, Vector3.zero, Vector3.zero
	if c.chair and c.chair.Parent then
		local ok, err = pcall(take, c)
		if not ok then warn("Zeko chair: " .. tostring(err)) end
	end
	if c.sits then pose(c) end
	c.free = true
	return true
end
local function watched(c, r)
	local s = workspace.CurrentCamera.CameraSubject
	if s and s:IsA("Humanoid") then s = s.RootPart end
	if not s or not s:IsA("BasePart") or s:IsDescendantOf(c) or not s:IsDescendantOf(workspace) or act.camera.flying() ~= nil then return end
	local root = s.AssemblyRootPart
	if not root or root.Anchored or (s.Position - r.Position).Magnitude > 30 or rider(s) or not mine(root) then return end
	return s
end
local function find()
	local c = player.Character
	local h, r = c and c:FindFirstChildOfClass("Humanoid"), c and c:FindFirstChild("HumanoidRootPart")
	if not h or h.Health <= 0 then car = nil return end
	if carried then
		if carried.hum == h and carried.root == r then return carried end
		giveBack()
	end
	local seat, base = h.SeatPart, nil
	if seat then base = seat:IsDescendantOf(workspace) and seat or nil elseif r then base = mounted(c, h, r) or watched(c, r) end
	if not base then
		if r and h.Sit then return bodyRide(h, r, nil, nil, "Only flying works here.") end
		car = nil
		return
	end
	local root = base.AssemblyRootPart or base
	if not seat or not seat:IsA("VehicleSeat") then
		if not r then car = nil return end
		if root.Anchored then return bodyRide(h, r, base, seat, "This one is fixed in place. Only flying works.") end
		if not mine(root) then return bodyRide(h, r, base, seat, "You don't steer this one. Only flying works.") end
	end
	if car and car.base == base and car.root == root and os.clock() - seenAt < (#car.all > 1500 and 15 or 3) then return car end
	seenAt = os.clock()
	local joined, count = {}, 0
	for _, p in root:GetConnectedParts(true) do if not p:IsDescendantOf(c) or seat and p == seat then joined[p] = true count += 1 end end
	if base ~= r and not joined[base] then joined[base] = true count += 1 end
	local model, up = nil, base.Parent
	while up and up ~= workspace and up ~= game and up ~= c do
		if up:IsA("Model") then
			if up:GetExtentsSize().Magnitude < 160 then model = up
			else
				local all_, of = 0, 0
				for _, p in up:GetDescendants() do if p:IsA("BasePart") then all_ += 1 if joined[p] then of += 1 end end end
				if of >= all_ * 0.5 and of > 0 then model = up else break end
			end
		end
		up = up.Parent
	end
	local all, loose, known, movers, minds = {}, {}, { [root] = true }, {}, {}
	local body = {}
	local function add(o)
		if o:IsA("BasePart") then
			all[#all + 1] = o
			local top = o.AssemblyRootPart
			if top and not known[top] and not o.Anchored then known[top] = true loose[#loose + 1] = top end
		elseif MOVERS[o.ClassName] then movers[#movers + 1] = o
		elseif o:IsA("Humanoid") and o ~= h then minds[#minds + 1] = o end
	end
	for _, o in (model or base):GetDescendants() do add(o) end
	if not model then add(base) end
	local skip = { model or base, c, workspace.CurrentCamera }
	for p in joined do
		body[#body + 1] = p
		if p ~= base and not (model and p:IsDescendantOf(model)) then
			skip[#skip + 1] = p
			add(p)
			for _, o in p:GetDescendants() do if not joined[o] then add(o) end end
		end
	end
	for _, o in c:GetDescendants() do if o:IsA("BasePart") and not joined[o] then all[#all + 1] = o elseif not seat and MOVERS[o.ClassName] then movers[#movers + 1] = o end end
	local face = seat or r
	local turn = facing(root, face)
	local cf, size
	local real = {}
	for _, p in model and turn == CFrame.identity and all or body do
		if (p.CanCollide or p.Transparency < 0.95) and not p:IsDescendantOf(c) and (p.Position - root.Position).Magnitude < 400 then real[#real + 1] = p end
	end
	local mid
	mid, size = around(#real > 0 and real or body, root.CFrame * turn)
	cf = turn * CFrame.new(mid)
	car = { seat = seat, base = base, face = face, turn = turn, model = model, root = root, hum = h, all = all, loose = loose, movers = movers, minds = minds, offset = cf, size = size }
	ray.FilterDescendantsInstances, touch.FilterDescendantsInstances, dry.FilterDescendantsInstances = skip, skip, skip
	return car
end
local function need()
	local c = find()
	if c and not c.fixed then return c end
	say(c and c.why or "Sit in or on something first: a car, a boat, a horse.")
end
local function needFly()
	local c = find()
	if c then return c end
	local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	local r = h and h.Health > 0 and player.Character:FindFirstChild("HumanoidRootPart")
	return r and bodyRide(h, r) or nil
end
local function frame(c) return c.root.CFrame * c.turn end
local function look(c) return frame(c).LookVector end
local function ground(at, far) local hit = workspace:Raycast(at, Vector3.new(0, -far, 0), ray) return hit and at.Y - hit.Position.Y or nil end
local function put_(c, cf)
	local parts = { c.root, unpack(c.loose) }
	cf *= c.turn:Inverse()
	if c.model then c.model:PivotTo(cf * c.root.CFrame:ToObjectSpace(c.model:GetPivot())) else c.root.CFrame = cf end
	for _, p in parts do if p.Parent then p.AssemblyLinearVelocity, p.AssemblyAngularVelocity = Vector3.zero, Vector3.zero end end
end
local tapAt
local function letGo() if tapAt then tapAt = nil V:SendKeyEvent(false, Enum.KeyCode.W, false, game) end end
local function awake(c, soft_)
	if not c.root.Anchored then letGo() return true end
	if not tapAt then tapAt = os.clock() V:SendKeyEvent(true, Enum.KeyCode.W, false, game) end
	if os.clock() - tapAt > 1.5 then letGo() if soft_ then return nil end c.root.Anchored = false return true end
	return false
end
local ours = setmetatable({}, { __mode = "k" })
local function rig(root, turn)
	local a = make("Attachment", root, { CFrame = turn or CFrame.identity })
	local go = make("LinearVelocity", root, { Attachment0 = a, RelativeTo = Enum.ActuatorRelativeTo.World, ForceLimitsEnabled = false, VectorVelocity = root.AssemblyLinearVelocity })
	local face = make("AlignOrientation", root, { Attachment0 = a, Mode = Enum.OrientationAlignmentMode.OneAttachment, RigidityEnabled = true, CFrame = CFrame.lookAt(Vector3.zero, flat((root.CFrame * (turn or CFrame.identity)).LookVector)) })
	ours[go], ours[face] = true, true
	return { go = go, face = face, root = root, off = function() for _, o in { go, face, a } do o:Destroy() end end }
end
local resting = {}
local function wake() for o, v in resting do resting[o] = nil if o.Parent then pcall(function() o[v[1]] = v[2] end) end end end
local function rest(o, prop, none)
	if ours[o] or not o.Parent then return end
	local now = o[prop]
	if now ~= none then resting[o] = { prop, now } o[prop] = none end
end
local function calm(c)
	for _, o in c.movers do
		local prop = MOVERS[o.ClassName]
		if prop ~= "Enabled" then rest(o, prop, Vector3.zero)
		elseif not o.Attachment1 or o.Attachment1:IsDescendantOf(workspace) and o.Attachment1:FindFirstAncestorWhichIsA("BasePart").AssemblyRootPart ~= c.root and (not c.model or not o.Attachment1:IsDescendantOf(c.model)) then rest(o, prop, false) end
	end
	for _, o in c.minds do rest(o, "PlatformStand", true) end
	if not c.seat then rest(c.hum, "PlatformStand", true) end
end
local function clear(c, v, dt)
	local brake, box = math.max(dt * 2, 1 / 30), Vector3.new(math.min(c.size.X * 0.85, 500), math.max(c.size.Y * 0.6, 1), math.min(c.size.Z * 0.9, 500))
	local at = c.root.CFrame * c.offset
	for _ = 1, 3 do
		if v.Magnitude < 1 then break end
		local far = v * brake * 1.5 + v.Unit * 1.5
		if far.Magnitude > 900 then far = far.Unit * 900 end
		local hit = workspace:Blockcast(at, box, far, c.wet and dry or ray)
		if not hit then break end
		local into_ = v:Dot(hit.Normal)
		local most = math.max(hit.Distance - 1, 0) * math.abs(into_) / v.Magnitude / brake
		if into_ >= -most then break end
		v -= hit.Normal * (into_ + most)
	end
	return v
end
local ghost = {}
local function solid() for p in ghost do if p.Parent then p.CanCollide = true end end table.clear(ghost) end
local function thin(c, want)
	if not want then if next(ghost) then solid() end return end
	for _, p in c.all do if p.CanCollide then ghost[p] = true p.CanCollide = false end end
end
local SINK, sunk = { Enum.KeyCode.E, Enum.KeyCode.Q, Enum.KeyCode.Space, Enum.KeyCode.LeftShift }, false
local function sink(want)
	if want == sunk then return end
	sunk = want
	if want then CAS:BindActionAtPriority("ZekoCar", function() return Enum.ContextActionResult.Sink end, false, Enum.ContextActionPriority.High.Value + 1, unpack(SINK)) else pcall(CAS.UnbindAction, CAS, "ZekoCar") end
end
local fl
local function under(c)
	local cf, half = c.root.CFrame * c.offset, c.size / 2
	return c.root.Position.Y - cf.Position.Y + math.abs(cf.RightVector.Y) * half.X + math.abs(cf.UpVector.Y) * half.Y + math.abs(cf.LookVector.Y) * half.Z
end
local function drop()
	if not fl then return end
	local id = fl.id
	if fl.rig then fl.rig.off() end
	fl = nil
	giveBack()
	wake()
	letGo()
	sink(false)
	solid()
	act.stopped(id)
end
local function begin(id)
	local c = needFly()
	if not c then return false end
	if Car.stopRoute then Car.stopRoute() end
	if Car.stopShow then Car.stopShow() end
	if fl and fl.root == c.root then
		local old = fl.id
		fl.id, fl.land, fl.high = id, nil, nil
		if old ~= id then act.stopped(old) end
		return
	end
	drop()
	if c.fixed then carried = c end
	local high = under(c)
	local top = workspace:Raycast(c.root.Position + Vector3.yAxis * (c.size.Y + 2), Vector3.new(0, -c.size.Y * 2 - 4, 0), ray)
	c.wet = top ~= nil and top.Material == Enum.Material.Water
	local floor_ = ground(c.root.Position, 40 + high)
	fl = { id = id, root = c.root, base = c.base, wet = c.wet, yaw = flat(look(c)), rest = c.wet and c.root.Position.Y - top.Position.Y or math.clamp(floor_ or high, 0.5, math.max(9, high + 3)), sea = not c.wet and not floor_ and not ground(c.root.Position, 2000) and math.abs(c.root.AssemblyLinearVelocity.Y) < 8 and c.root.Position.Y or nil, f = 0, s = 0, u = 0, bank = 0, pitch = 0, fast = 1 }
end
local function finish(id) if fl and fl.id == id then if fl.rig then fl.land = os.clock() else drop() end end end
for _, id in { "carfly", "roadster" } do act.run[id] = { start = function() return begin(id) end, stop = function() finish(id) end } end
act.run.cartrick = { once = function()
	if not fl and act.run.carhop then return act.run.carhop.once() end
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
local function swap(c)
	local h = c.hum
	local r = h.Parent and h.Parent:FindFirstChild("HumanoidRootPart")
	if not r then return drop() end
	if fl.rig then fl.rig.off() end
	wake()
	solid()
	car = nil
	carried = bodyRide(h, r, c.base, c.seat)
	fl.root, fl.base, fl.rig, fl.vel, fl.was, fl.stuck, fl.rest = r, carried.base, nil, Vector3.zero, nil, 0, math.max(under(carried), 1)
end
local function flyStep(dt, c)
	if fl.root ~= c.root then
		if fl.base ~= c.base then return drop() end
		if fl.rig then fl.rig.off() end
		fl.root, fl.rig = c.root, nil
	end
	c.wet = fl.wet
	if not fl.rig then
		if c.fixed then
			local out = free(c)
			if out == nil then return end
			if not out then say("This game holds you in place, so nothing can fly here.") return drop() end
			fl.vel = Vector3.zero
		else
			local up = awake(c, true)
			if up == nil then return swap(c) end
			if not up then return end
		end
		fl.rig, fl.vel = rig(c.root, c.turn), fl.vel or c.root.AssemblyLinearVelocity
		sink(true)
	end
	calm(c)
	if not fl.rig.go.Parent then return drop() end
	if c.root.Anchored then c.root.Anchored = false end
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
	if style == "Steer" and (UIS.MouseBehavior ~= Enum.MouseBehavior.Default or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) and (f ~= 0 or s ~= 0) then style = "Look" end
	if style == "Steer" then
		turned = -fl.s * math.rad(rate) * dt
		local turn = CFrame.Angles(0, turned, 0)
		fl.yaw, fl.vel = flat(turn * fl.yaw), turn * fl.vel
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
	if fl.was and not mine(c.root) and fl.vel.Magnitude > 15 and (at - fl.was).Magnitude < fl.vel.Magnitude * dt * 0.2 then
		fl.stuck = (fl.stuck or 0) + dt
		if fl.stuck > 1 then
			if not c.fixed then return swap(c) end
			say("This game holds you in place, so nothing can fly here.")
			return drop()
		end
	else fl.stuck = 0 end
	fl.was = at
	local lift = fl.wet and c.size.Y + 2 or 0
	local h = ground(at + Vector3.yAxis * lift, 2000 + lift)
	h = h and h - lift
	if fl.sea and not h then h = at.Y - fl.sea + fl.rest end
	if hover or fl.land then local next_ = ground(at + fl.vel * FLAT * 0.35 + Vector3.yAxis * 2, 2000) if next_ and h then h = math.min(h, math.max(next_ - 2, 0)) end end
	if fl.land then
		dir *= 0.4
		local v = fl.vel:Lerp(dir * speed, soft(dt, 3))
		fl.vel = Vector3.new(v.X, fl.vel.Y + ((h and -math.clamp((h - fl.rest) * 1.4, 4, 150) or 0) - fl.vel.Y) * soft(dt, 5), v.Z)
		if not fl.low or at.Y < fl.low - 1 then fl.low, fl.lowAt = at.Y, os.clock() end
		if h and (h <= fl.rest + 0.7 or h < fl.rest + 8 and os.clock() - fl.lowAt > 0.5) then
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
			fl.high = math.clamp((fl.high or math.max(val(id, 8), h - fl.rest)) + fl.u * math.max(speed * 0.3, 30) * dt, 0, 1800)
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
local cruise, push, pair, mixIn, overAt = nil, 0, nil, 0, nil
local UNIT = { mph = 0.28 * 2.23694, ["km/h"] = 0.28 * 3.6, studs = 1 }
local function speedWords(v) local u = val("cardash", 0) return math.round(v * UNIT[u]) .. " " .. u end
act.run.speedhold = { start = function()
	local c = need()
	if not c then return false end
	local v = c.root.AssemblyLinearVelocity:Dot(flat(c.face.CFrame.LookVector))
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
	local look = flat(look(c))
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
	if root.Anchored then cruise = cruise and act.stopped("speedhold") return end
	local v, fwd, right = root.AssemblyLinearVelocity, flat(c.face.CFrame.LookVector), flat(c.face.CFrame.RightVector)
	local fast, along, lat = (v * FLAT).Magnitude, v:Dot(fwd), v:Dot(right)
	local gas, turn = keys()
	if gas == 0 and turn == 0 and c.seat and c.seat:IsA("VehicleSeat") and not still() then gas, turn = c.seat.ThrottleFloat, c.seat.SteerFloat end
	local h = ground(root.Position, 14)
	local onRoad = h ~= nil
	local braking, nitro, boost = active("carbrake"), active("carnitro"), active("carboost")
	local dv = Vector3.zero
	push = (boost or nitro) and not braking and onRoad and math.min(push + dt * 3, 1) or 0
	if push > 0 then
		local want = gas ~= 0 and gas or nitro and (along < -2 and -1 or 1) or 0
		local top, more = boost and val("carboost", 2) or math.max(math.abs(along) + 20, 60), boost and val("carboost", 3) or 60
		if nitro then local k = val("carnitro", 2) / 100 top, more = boost and top * k or math.max(top, 90 * k), more * k end
		if want > 0 and along < top then dv += fwd * math.min(more * push * dt * want * math.clamp((top - along) / 40, 0.05, 1), top - along)
		elseif want < 0 and along < 2 and along > -top * 0.5 then dv += fwd * math.max(more * push * dt * want, -top * 0.5 - along) end
	end
	if cruise then
		if braking or gas < -0.1 or down("Space") and not still() then act.stopped("speedhold") cruise = nil say("Cruise stopped.")
		elseif gas > 0.1 and along > cruise then cruise = along
		elseif along < cruise and onRoad then dv += fwd * math.min(80 * dt, (cruise - along) * soft(dt, 6)) end
	end
	if braking then dv -= v * FLAT * soft(dt, 3.5)
	elseif val("carbrake", 2) == "On" and gas * along < 0 and math.abs(along) > 1 then dv -= fwd * along * soft(dt, 3) end
	local own = frame(c)
	local spin = own:VectorToObjectSpace(root.AssemblyAngularVelocity)
	local was = spin
	if onRoad then
		local yaw = spin.Y
		local a, b = turn > 0, yaw > 0
		if math.abs(turn) <= 0.2 then pair = nil elseif pair and pair[1] ~= a and pair[2] == b then yaw = 0 elseif math.abs(yaw) > 0.15 then pair = { a, b } end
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
	if isOn("cargrip") and val("cargrip", 2) == "On" and own.UpVector.Y > 0.2 then local k = math.exp(-dt * 6) spin *= Vector3.new(k, 1, k) end
	if dv.Magnitude > 0 then root.AssemblyLinearVelocity = v + dv end
	if spin ~= was then root.AssemblyAngularVelocity = own:VectorToWorldSpace(spin) end
	if val("unstuck", 1) == "By itself" and own.UpVector.Y < 0.2 and v.Magnitude < 12 then
		overAt = overAt or os.clock()
		if os.clock() - overAt > 1 then overAt = nil unstuck() end
	else overAt = nil end
end
local locked
local function lock(h)
	if locked == h then return end
	if locked then pcall(locked.SetStateEnabled, locked, Enum.HumanoidStateType.Jumping, true) locked = nil end
	if h and h:GetStateEnabled(Enum.HumanoidStateType.Jumping) then h:SetStateEnabled(Enum.HumanoidStateType.Jumping, false) locked = h end
end
Car.needFly, Car.find, Car.need, Car.rig, Car.clear, Car.thin, Car.awake, Car.letGo, Car.put, Car.ground, Car.flat, Car.soft, Car.keys, Car.drop = needFly, find, need, rig, clear, thin, awake, letGo, put_, ground, flat, soft, keys, drop
Car.ray, Car.look = ray, look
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
	local jump = act.armed.carbrake and val("carbrake", 0) == "Space"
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
	local real = c and not c.fixed and c or nil
	for name, f in Car.steps do if step(name, f, dt, real) then busy = true end end
	lock(c and not (c.fixed and not c.free) and (fl or busy or isOn("seatlock") or jump and c.seat and (active("carbrake") or (c.root.AssemblyLinearVelocity * FLAT).Magnitude > 8)) and c.hum or nil)
	if not c then return end
	if fl then step("fly", flyStep, dt, c) elseif not busy and real then step("drive", drive, dt, c) end
end)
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
		local along = c and v:Dot(flat(c.face.CFrame.LookVector)) or 0
		speed.Text, unit.Text = tostring(math.round((fl and v or v * FLAT).Magnitude * UNIT[val("cardash", 0)])), val("cardash", 0)
		gear.Text = not c and "P" or fl and "F" or c.root.Anchored and "P" or along < -2 and "R" or math.abs(along) < 1 and "N" or "D"
		high.Text = fl and fl.above and math.round(fl.above * 0.28) .. " m up" or ""
		high.Visible = high.Text ~= ""
		local now = Car.words and Car.words() or fl and (fl.land and "Landing" or fl.fast > 1.05 and "Fast") or active("carnitro") and "Nitro" or active("carboost") and "Boost" or cruise and "Cruise" or ""
		doing.Text, doing.Visible = now, now ~= ""
	end
	table.insert(act.camera.order, "cardash")
end
act.off[#act.off + 1] = function() drop() wake() letGo() giveBack() solid() lock(nil) sink(false) end
end) into = binds if not ok then warn("Zeko page vehicle.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
local Car, player = act.car, game:GetService("Players").LocalPlayer
local FLAT, flat, soft = Vector3.new(1, 0, 1), Car.flat, Car.soft
local FILE = ROOT .. "routes/" .. tostring(game.GameId) .. ".json"
pcall(makefolder, ROOT .. "routes")
local R = { pick = false, list = {} }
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
	local p, v, look, last = c.root.Position, c.root.AssemblyLinearVelocity, Car.look(c), rec.p[#rec.p]
	if last and (p - Vector3.new(last[1], last[2], last[3])).Magnitude < 0.8 then return end
	if #rec.p < 9000 then table.insert(rec.p, { tenth(p.X), tenth(p.Y), tenth(p.Z), tenth(v.Magnitude), math.round(look.X * 100) / 100, math.round(look.Z * 100) / 100 }) end
end
local function smooth(r)
	local pos, far = {}, { 0 }
	for i, q in r.p do pos[i] = Vector3.new(q[1], q[2], q[3]) if i > 1 then far[i] = far[i - 1] + (pos[i] - pos[i - 1]).Magnitude end end
	return { r = r, pos = pos, far = far, long = far[#far] }
end
local function between(w, s)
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
local function aim(a, p)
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
	if not c then if ap.rig then ap.rig.off() ap.rig = nil end ap.lost = true return end
	if ap.lost or ap.root ~= c.root then if ap.rig then ap.rig.off() ap.rig = nil end ap.lost, ap.root = false, c.root aim(ap, c.root.Position) end
	local minutes = val("autopilot", 11)
	if minutes > 0 and os.clock() - ap.began > minutes * 60 then return quit("Time is up.", true) end
	if not ap.rig then
		if ap.hands == nil and not Car.awake(c) then return true end
	end
	local hands = val("autopilot", 12)
	local f, s = Car.keys()
	local driving = f ~= 0 or s ~= 0 or act.active("carbrake")
	if not driving then ap.free = true end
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
	if not ap.rig then ap.rig, ap.vel, ap.yaw = Car.rig(c.root, c.turn), c.root.AssemblyLinearVelocity, flat(Car.look(c)) ap.speed = ap.vel.Magnitude end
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
		top *= math.clamp(1.6 - off / 25, 0.15, 1)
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
		if ap.dir < 0 and val("autopilot", 8) ~= "Backward" and not ap.join then local q = ap.w.r.p[between(ap.w, ap.s)] to = flat(Vector3.new(q[5], 0, q[6]), to) end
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
local Car, active = act.car, act.active
local Players = game:GetService("Players")
local off, seen, pad, floorY, held, passed, sits = {}, {}, nil, nil, false, 0, 0
local ray, box = RaycastParams.new(), OverlapParams.new()
local UP = Vector3.yAxis
local function hidePad() if pad then pad:Destroy() pad = nil end end
local function back(p) if p.Parent then p.CanCollide = true end off[p], seen[p] = nil, nil end
local function tall(p) local c, z = p.CFrame, p.Size return math.abs(c.RightVector.Y) * z.X + math.abs(c.UpVector.Y) * z.Y + math.abs(c.LookVector.Y) * z.Z end
local function topOf(p) return p.Position.Y + tall(p) / 2 end
local function isRoad(p)
	local c, z = p.CFrame, p.Size
	local axis, thinnest = c.RightVector, z.X
	if z.Y < thinnest then axis, thinnest = c.UpVector, z.Y end
	if z.Z < thinnest then axis, thinnest = c.LookVector, z.Z end
	return thinnest < 6 and math.abs(axis.Y) > 0.6 and math.max(z.X, z.Y, z.Z) > thinnest * 2
end
local function inside(cf, size) local near = {} for _, p in workspace:GetPartBoundsInBox(cf, size, box) do near[p] = true end return near end
local function settle(near)
	local now = os.clock()
	for p in off do if not p.Parent then off[p], seen[p] = nil, nil elseif near[p] then seen[p] = now elseif now - (seen[p] or 0) > 0.6 then back(p) end end
end
function Car.steps.walls(_, c)
	local want = active("carwalls") and c and not Car.flying()
	if not want and not next(off) and not ((held or os.clock() - passed < 10) and c and not Car.flying()) then held, passed = false, 0 return hidePad() end
	local char = Players.LocalPlayer.Character
	local skip = { workspace.CurrentCamera, c and c.model or nil }
	for _, q in Players:GetPlayers() do if q.Character then skip[#skip + 1] = q.Character end end
	if pad then skip[#skip + 1] = pad end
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
	local touching = false
	if next(off) then for p in inside(cf, size + Vector3.one * 3) do if off[p] then touching, passed = true, os.clock() break end end end
	if want and passed > 0 then passed = os.clock() end
	local missing = false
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
	held = held or touching or missing
	if not missing and below(cf.Position, 60, bottom) or not floorY or bottom < floorY - 30 or Car.flying() then held = false end
	if not held then return hidePad() end
	if bottom < floorY + sits - 0.8 then
		local now = c.root.AssemblyLinearVelocity
		c.root.AssemblyLinearVelocity = Vector3.new(now.X, math.max(now.Y, math.min(12, (floorY + sits - bottom) * 5)), now.Z)
	end
	if not pad then pad = make("Part", workspace, { Name = "ZekoFloor", Anchored = true, CanCollide = true, CanTouch = false, Transparency = 1, Size = Vector3.new(500, 1, 500) }) end
	local spot = Vector3.new(math.round(cf.Position.X / 100) * 100, floorY - 0.5, math.round(cf.Position.Z / 100) * 100)
	if pad.Position ~= spot then pad.Position = spot end
end
Car.walls = function() return off, pad end
act.off[#act.off + 1] = function() for p in off do back(p) end hidePad() end
end) into = binds if not ok then warn("Zeko page vehicle3-walls.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
local Car, active, tap = act.car, act.active, act.tap
local FN, IDS = {}, {}
for _, f in D.features do if f.group then FN[f.id] = f if f.id ~= "cardock" and f.id ~= "cardash" then IDS[#IDS + 1] = f.id end end end
local MOVES, fan = {}, false
for _, f in D.features do if f.group == "Show" then MOVES[#MOVES + 1] = f.id end end
FN.carshow = { id = "carshow", name = "Show", short = "Show", o = {} }
IDS[#IDS + 1] = "carshow"
local FLIES = { carfly = true, roadster = true }
local HOLDS = { carnitro = true, carbrake = true }
local wanted = {}
act.wanted = wanted
local function lit(id) if id == "carshow" then return fan end if Car.moving and Car.moving() == id then return true end if tap[id] then return active(id) or wanted[id] == true end return isOn(id) end
local function click(id, tile)
	if tile and HOLDS[id] then
		local was = active(id) or wanted[id]
		if active(id) then act.halt(id) end
		wanted[id] = not was or nil
		if not was then say((act.holds(id) and "Hold " or "Press ") .. act.keyName(id) .. " while you drive.") end
		return runBinds()
	end
	if id == "carshow" then fan = not fan and os.clock() return runBinds() end
	if not tap[id] then
		S.on[id] = not isOn(id)
		save()
		apply()
	elseif act.run[id] and act.run[id].once then if Car.need() then act.run[id].once() end
	elseif active(id) then act.halt(id)
	elseif (FLIES[id] and Car.needFly or Car.need)() then act.begin(id) end
end
Car.click = click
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
local R, UNDER, GAP, MAIN, SMALL, WIDE, MOST = 58, 19, 9, 46, 36, 560, 12
local inCar, seated, open, unlocked, since, pick, drag, held = false, false, false, false, 0, nil, nil, nil
local layer = make("Frame", act.hud, { ZIndex = 0 })
local zoom = make("UIScale", layer)
local items = {}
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
local function item(name, w, h, k, mode)
	local b = make("TextButton", layer, { AnchorPoint = Vector2.new(0.5, 0.5), Size = px(w, h), Visible = false })
	surface(b, k, mode)
	local it = { name = name, b = b, w = w, h = h, x = 0, y = 0, s = 0, vx = 0, vy = 0, vs = 0, tx = 0, ty = 0, want = 0, size = 1, scale = make("UIScale", b), glow = aura(b, k, mode), flash = 0, over = false }
	local ring = make("Frame", b, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 5 })
	corner(ring, k)
	local edge = make("UIStroke", ring, { Name = "Aim", Thickness = 2 })
	bind(function() edge.Color = L.acc end)
	function it.pop()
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
local buttons = {}
for _, id in IDS do
	local mode = function() return lit(id) and "acc" or "row" end
	local it = item(id, R, R, FULL, mode)
	glyph(it.b, id, 26, onTint(mode), { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5) })
	local name = text(it.b, 12, "semi", function() return WHITE end, { Text = FN[id].short, Position = dim(0.5, 0, 1, 3), AnchorPoint = Vector2.new(0.5, 0), Size = px(R + 14, 16), TextXAlignment = Enum.TextXAlignment.Center, TextTruncate = Enum.TextTruncate.AtEnd })
	make("UIStroke", name, { Name = "Aim", Thickness = 1.5, Color = BLACK, Transparency = 0.45 })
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
local picker = item("picker", 430, 0, 0.72, function() return "edit" end)
picker.b.AutomaticSize = AUTO.Y
picker.b.Active = true
local box = make("Frame", picker.b, { Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, ZIndex = 2 })
list(box, 6, true, { Wraps = true, VerticalAlignment = Enum.VerticalAlignment.Top })
make("UIPadding", box, { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12) })
local choices = {}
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
local keys = make("Frame", box, { Size = dim(1, 0, 0, 38) })
list(keys, 6, true)
text(keys, 14, "medium", "ink", { Text = "Key", Size = dim(0, 0, 1, 0), AutomaticSize = AUTO.X, LayoutOrder = 1 })
local function mode_()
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
local function arm()
	local all = inCar and isOn("cardock")
	local air = inCar and Car.flying() ~= nil
	local c = inCar and not air and Car.find()
	local legs = c and not c.seat
	for id in tap do act.armed[id] = (all and not (legs and HOLDS[id]) and not (c and c.fixed and not FLIES[id]) or inCar and (wanted[id] or act.active(id) or air and (id == "carbrake" or id == "cartrick"))) and true or nil end
end
local function shape()
	if isShut and L.listen and tap[L.listen] and L.listen ~= pick then L.listen = nil end
	keys.Visible = pick ~= nil and tap[pick] == true
	local way = mode_() ~= nil
	for _, c in ways do c.Visible = way end
	arm()
	local move_ = pick ~= nil and pick ~= "plus" and not table.find(dock.list, pick)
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
		new.x, new.y, new.s, new.size = from.x, from.y, 0.4, from.size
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
			Run.RenderStepped:Wait()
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
	upward = cy > H * 0.6
	for _, it in items do it.want = 0 end
	main.tx, main.ty = cx - side * (SMALL + GAP) / 2, cy
	more.tx, more.ty = main.tx + main.w / 2 + GAP + SMALL / 2, cy
	lock.tx, lock.ty = more.tx + (open and SMALL + GAP or 0), cy
	local seated = seated and isShut
	if seated then main.want, more.want, lock.want = 1, 1, open and 1 or 0 end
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
		for _, it in ipairs(l) do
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
	if alone then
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
	if not i then
		if #dock.list >= MOST then return say("The bar is full.") end
		i = #dock.list + 1
		dock.list[i] = d.id
	end
	local x, y = d.it.x, d.it.y
	local close, dist = nil, 1e9
	for _, it in inRow do local far = (it.tx - x) ^ 2 + (it.ty - y) ^ 2 if far < dist then close, dist = it, far end end
	if not close then close, dist = main, (main.tx - x) ^ 2 + (main.ty + MAIN + R / 2 - y) ^ 2 end
	if math.sqrt(dist) < R * math.max(close.size, d.it.size) + 14 then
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
	arm()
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
		local sway = unlocked and it ~= picker and it ~= lock and it ~= more and not (drag and drag.it == it)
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
	local g = make("ImageLabel", dots, { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = px(17, 17), Image = sprite, ImageRectSize = Vector2.new(D.cell, D.cell), ImageRectOffset = Vector2.new(D.cell * (D.logo - 2), 0), ZIndex = 4 })
	bind(function() g.ImageColor3 = mode() == "acc" and onTint(mode)() or S.open == f.id and L.ink or L.dim end)
	press(dots, function() S.open = S.open ~= f.id and f.id or false save() redraw() end)
	press(b, function()
		click(f.id, true)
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
local Car, active, FLAT = act.car, act.active, Vector3.new(1, 0, 1)
local flat, soft, ground = Car.flat, Car.soft, Car.ground
local LOOPS = { donut = true, wheelie = true, twowheels = true, cardance = true }
local TAU = math.pi * 2
local m
local function feet(c, rest)
	local own = c.turn:Inverse()
	local mid, half = own * c.offset.Position, c.size / 2
	local front, back, wide = mid.Z - half.Z * 0.62, mid.Z + half.Z * 0.62, half.X * 0.9
	local z0, z1, x1 = 0, 0, 0
	for _, p in c.loose do
		local at = own * c.root.CFrame:PointToObjectSpace(p.Position) - mid
		if math.abs(at.X) > half.X * 0.35 and math.abs(at.Z) < half.Z and at.Y < half.Y * 0.4 then z0, z1, x1 = math.min(z0, at.Z), math.max(z1, at.Z), math.max(x1, math.abs(at.X)) end
	end
	if z0 < -half.Z * 0.3 and z1 > half.Z * 0.3 then front, back, wide = mid.Z + z0, mid.Z + z1, math.min(x1 + 0.4, half.X) end
	local list_, clear_ = {}, math.min(half.Y * 0.4, 1.1)
	for _, side in { -1, 1 } do
		for _, z in { front, back } do list_[#list_ + 1] = Vector3.new(mid.X + wide * side, -rest, z) end
		for _, z in { mid.Z - half.Z, mid.Z + half.Z } do
			list_[#list_ + 1] = Vector3.new(mid.X + half.X * side, -rest + clear_, z)
			list_[#list_ + 1] = Vector3.new(mid.X + half.X * side * 0.8, -rest + half.Y * 2, z * 0.6)
		end
	end
	return list_
end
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
	if f then
		if LOOPS[id] or not f.rig or f.land then say("Land first.") return false end
		if not f.trick then
			local _, s = Car.keys()
			if id == "carhop" then act.run.cartrick.once() else f.trick = { at = os.clock(), pitch = 0, roll = s > 0 and -1 or 1, spin = s > 0 and -1 or 1, time = 1.3 } end
		end
		return
	end
	local h = ground(c.root.Position, 40)
	if not m and (not h or h > 11) then say("Get on the ground first.") return false end
	if m and not LOOPS[m.id] then return false end
	if not LOOPS[id] then
		local up = workspace:Raycast(c.root.Position, Vector3.yAxis * (val(id, 1) + c.size.Z / 2 + 6), Car.ray)
		if up then say("Not enough room above.") return false end
	end
	if Car.stopRoute then Car.stopRoute() end
	local old = m
	if old and old.root ~= c.root then drop() old = nil end
	if old and LOOPS[old.id] and old.id ~= id then act.stopped(old.id) end
	local v = c.root.AssemblyLinearVelocity * FLAT
	local yaw = old and old.yaw or flat(Car.look(c))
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
act.twin = { carhop = "cartrick", cartrick = "carhop" }
for _, id in { "carhop", "corkscrew" } do act.run[id] = { once = function() begin(id) end } end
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
		m.rig = Car.rig(c.root, c.turn)
	end
	if not m.rig.go.Parent then return drop() end
	if c.root.Anchored then c.root.Anchored = false end
	local t, id = os.clock() - m.at, m.id
	local at = c.root.Position
	local hit = workspace:Raycast(at + Vector3.yAxis * 2, Vector3.yAxis * -600, Car.ray)
	if not hit then return drop() end
	m.power += ((m.out and 0 or 1) - m.power) * soft(dt, m.out and 9 or 5)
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
	if (v - m.v).Magnitude > 1 then m.speed = v:Dot(m.yaw) if id ~= "donut" then m.v = v end end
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
local Light = game:GetService("Lighting")
local kit = act.kit
local base, keep, part = kit.base, kit.keep, kit.part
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
	local night = math.clamp((0.1 - Light:GetSunDirection().Y) / 0.2, 0, 1)
	for _, prop in { "Ambient", "OutdoorAmbient" } do
		local c = base("bright", Light, prop)
		keep("bright", Light, prop, Color3.new(math.max(c.R, lit_), math.max(c.G, lit_), math.max(c.B, lit_)))
	end
	keep("bright", Light, "Brightness", math.max(base("bright", Light, "Brightness"), 2 * k))
	keep("bright", Light, "ExposureCompensation", math.max(base("bright", Light, "ExposureCompensation"), 0) + 0.7 * k * night)
	keep("bright", Light, "GlobalShadows", false)
	for _, e in dark do if base("bright", e, "Brightness") < 0 then keep("bright", e, "Brightness", 0) end end
end)
local passed = 0
part("time", function(dt, first)
	if first or val("time", 1) == "Stand still" then passed = 0 else passed += dt / 30 end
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
local CS, Pl, Run, Path = game:GetService("CollectionService"), game:GetService("Players"), game:GetService("RunService"), game:GetService("PathfindingService")
local UIS, Http, me = game:GetService("UserInputService"), game:GetService("HttpService"), game:GetService("Players").LocalPlayer
local FILE = "Zeko/farm/" .. tostring(game.GameId) .. ".json"
pcall(makefolder, "Zeko/farm")
local F = { groups = {}, no = {}, avoid = {}, move = "Auto", speed = 90, got = 0, state = "idle", log = {} }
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
local function has(s, list)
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
	n = n:gsub("(%l)%u$", "%1")
	return n == "" and "?" or n
end
local function learn(g, by)
	g.last = g.last or {}
	table.insert(g.last, by)
	if #g.last > 9 then table.remove(g.last, 1) end
	local s = table.clone(g.last)
	table.sort(s)
	g.worth = s[(#s + 1) // 2]
end
local function sizeOf(o) return o:IsA("Model") and o:GetExtentsSize() or o:IsA("BasePart") and o.Size or Vector3.zero end
local function big(o)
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
local function alive(o)
	while o and o ~= workspace do if o:FindFirstChildOfClass("Humanoid") then return true end o = o.Parent end
	return o == nil
end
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
	return { home = live and p:GetFullName() or nil, how = how, o = r, src = src, name = n, live = live, act = how == "prompt" and o.ActionText .. " " .. o.ObjectText or "", key = how .. "|" .. n .. "|" .. (how == "prompt" and o.ActionText or "") .. (live and "|" .. p.Name or "") }
end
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
local noisy = {}
local function rose(a, b)
	local best, by
	for k, v in b do
		if a[k] and v > a[k] and not noisy[k] then
			local rank = k:sub(1, 1) == "*" and 1 or k:sub(1, 1) == "@" and 2 or 3
			if not best or rank < best then best, by = rank, { v - a[k], k:match("[^%.%*@]+$") } end
		end
	end
	return by and by[1] or 0, by and by[2] or nil
end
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
local function guard()
	closers, known, trapped = {}, {}, nil
	for _, b in me.PlayerGui:GetDescendants() do if b:IsA("GuiButton") then if isCloser(b) then closers[#closers + 1] = b known[b] = shown(b) end end end
end
local guiAdded = me.PlayerGui.DescendantAdded:Connect(function(b) if b:IsA("GuiButton") and #closers > 0 then task.defer(function() if b.Parent and isCloser(b) then closers[#closers + 1] = b end end) end end)
local function lookForWindow()
	for _, b in closers do if b.Parent then local s = shown(b) if s and not known[b] then trapped = b return end known[b] = s end end
end
local function robux() return act and act.clicks and act.clicks.robux() end
local goal, pace, pulled = nil, 90, 0
local function inCar(h)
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
	if os.clock() - handsAt < 1.5 then lastSet = nil return end
	local h, r = body()
	if not r or inCar(h) then lastSet = nil return end
	if lastSet and (r.Position - lastSet).Magnitude > 200 then F.avoid[#F.avoid + 1] = lastSet goal = nil lastSet = nil trapped = true return end
	if lastSet and (r.Position - lastSet).Magnitude > math.max(12, pace * dt * 3) then pulled += 1 end
	local d = goal - r.Position
	local step = d.Magnitude > 0.05 and d.Unit * math.min(d.Magnitude, pace * dt) or Vector3.zero
	r.AssemblyLinearVelocity, r.AssemblyAngularVelocity = Vector3.zero, Vector3.zero
	r.CFrame = CFrame.new(r.Position + step) * r.CFrame.Rotation
	lastSet = r.Position
end)
local going = false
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
			if os.clock() - t0 > 2.5 then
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
local ride
local under = RaycastParams.new()
local function floorAt(p, deep)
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
local rideAt, rideLost = nil, 0
local function rideHere(new)
	local h, r = body()
	if new then ride, rideAt, rideLost = h and h.SeatPart and {} or nil, nil, 0 end
	if not ride or not h or not h.SeatPart then return end
	local hit = floorAt(r.Position, 12)
	if hit then ride[hit.Instance.Name] = true rideAt, rideLost = hit.Position, 0 end
end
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
	lastSet = nil
	pulled, pace, goal = 0, 200, at
	task.wait(0.25)
	if (r.Position - at).Magnitude > 15 or pulled > 0 then goal = nil return false, "pulled back" end
	return true
end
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
local function gone(x)
	if not x.o:IsDescendantOf(workspace) or not x.src:IsDescendantOf(workspace) then return true end
	if x.how == "prompt" and x.src.Enabled == false then return true end
	if x.how == "touch" and x.wasTouch and not x.src:FindFirstChildWhichIsA("TouchTransmitter") then return true end
	if x.solid and not seen(x.o) then return true end
	return (posOf(x.o) - x.at).Magnitude > 40
end
local WAYS = { touch = { "stand", "touch", "lower", "wiggle" }, prompt = { "prompt", "hold", "closer" }, click = { "click", "closer" }, near = { "stand", "lower", "wiggle" } }
local function pull(x, r, way)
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
	for k, v in start do if k:match("^[%*@]") then before[k] = v end end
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
			if not goal and x.how ~= "click" and x.o:IsDescendantOf(workspace) then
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
		local by, what = rose(before, numbers())
		if by > 0 and G.stays then return true, by, what, way end
		if by > 0 and G.stays == nil and x.how ~= "near" then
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
local codes
local function evidence(G)
	if not codes then
		codes = {}
		for _, o in game:GetService("ReplicatedStorage"):GetDescendants() do if o:IsA("RemoteEvent") or o:IsA("RemoteFunction") or o:IsA("ModuleScript") then codes[#codes + 1] = o.Name:lower() end end
	end
	local w = G.name:lower():gsub("[^%a]", ""):gsub("s$", "")
	if #w < 4 then return false end
	local g = has(G.name, GOOD)
	if g and #g > 4 and #G.list > 2 and not has(G.path, DECOR) then for _, c in codes do if c:find(g, 1, true) and has(c:gsub(g, " ", 1), TAKE) then return true end end end
	for _, c in codes do if c:find(w, 1, true) and has(c:gsub(w, " ", 1), TAKE) then return true end end
	return false
end
local function gather(look, any)
	local G, taken, i = {}, {}, 0
	local all = workspace:GetDescendants()
	for pass = 1, 2 do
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
	local there = g.how ~= "near"
	for _, x in g.list do if there then break end there = seen(x.o) end
	g.sure = there and not part and not bad and (g.live or (good and (code or sign)) or (g.how ~= "near" and (good or verb and g.how == "prompt") and n >= 2 and not d)) and true or false
	g.n, g.score, g.why = n, s, table.concat(why, ", ")
end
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
		if not ok or not r or (p - r.Position).Magnitude > 220 then return end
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
local function ground(p)
	local hit = workspace:Raycast(p, Vector3.new(0, -500, 0), down)
	local at = hit and hit.Material ~= Enum.Material.Water and hit.Instance.CanCollide and not has(hit.Instance.Name, WET) and hit.Normal.Y > 0.7 and hit.Position + Vector3.new(0, 3.2, 0)
	return at and not blocked(at) and at or nil
end
local function land(home)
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
local function finish(home)
	local was = going
	going = true
	local _, r = body()
	local hit = ride and r and floorAt(r.Position, 60)
	local at = hit and ride[hit.Instance.Name] and hit.Position or rideAt
	if ride and at then flyTo(at + Vector3.new(0, 3.5, 0)) goal = nil else land(home) end
	going = was
end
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
	local good = {}
	for i, g in F.maybe do
		local ok = false
		if not going then break end
		if known_(g.key) then put(g) good[g.home or 0] = g.home and true or nil continue end
		if g.home and good[g.home] then put(g) continue end
		max -= 1
		if max < 0 then break end
		near(g.list)
		for j = 1, math.min(g.score < 6 and g.how == "near" and 1 or 2, #g.list) do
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
local spots = {}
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
function F.stop() going = false goal = nil end
function F.start(want)
	if going then return end
	local mine = {}
	for _, g in F.groups do if want and table.find(want, g.key) or not want and g.on then mine[g.key] = g end end
	if not next(mine) then return false end
	local _, r = body()
	if not r then return end
	local home, live, skip, kin, where = r.CFrame, {}, {}, {}, {}
	for _, g in mine do where[place(g)] = true if g.home then kin[g.home] = true end end
	local function ours(x)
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
		if os.clock() - zonesAt > 20 then zonesAt = os.clock() findZones() end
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
				skip[best.o] = os.clock() + 20 * best.fails ^ 2
				F.log[#F.log + 1] = "skipped " .. best.name .. ": " .. tostring(by)
			end
		else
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
local function closest(p)
	local _, r = body()
	if not r or (r.Position - p).Magnitude > 13 then return false end
	for _, q in Pl:GetPlayers() do local c = q ~= me and q.Character if c and (c:GetPivot().Position - p).Magnitude < (r.Position - p).Magnitude then return false end end
	return true
end
local eyes = {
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
			elseif w.x.solid and not seen(o) and closest(w.x.at) then watched[o] = nil mineNow(w.x, lastNum or {}) end
		end
		if next(watched) and now - (F.numAt or 0) > 2.5 then F.numAt = now lastNum = numbers() end
	end
end)
function F.off() F.stop() watching = false mover:Disconnect() guiAdded:Disconnect() for _, c in eyes do c:Disconnect() end end
F.load()
if act then act.farm = F act.off[#act.off + 1] = F.off end
end) into = binds if not ok then warn("Zeko page z-farm.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
local F, ID = act.farm, "farm"
local parts, order = act.camera.parts, act.camera.order
S.on[ID] = nil
local function count() local n = 0 for _, g in F.groups do if g.on then n += 1 end end return n end
local function here() return S.page == "farm" and not isShut end
local function read()
	F.move, F.speed, F.learn = val(ID, 1), val(ID, 2), val(ID, 3) == "On"
	F.safeSpeed = math.min(F.safeSpeed, F.speed)
end
act.run[ID] = {
	start = function()
		if F.state ~= "idle" then say("Farm is busy.") return false end
		local _, r = act.player.me()
		if count() == 0 then say(#F.groups == 0 and "Nothing to farm yet. Find things, or collect one yourself." or "Pick what to farm first.") return false end
		local h = game:GetService("Players").LocalPlayer.Character
		h = h and h:FindFirstChildOfClass("Humanoid")
		if h and F.inCar(h) then say("Get out of the car first.") return false end
		F.safeSpeed, F.walkOnly, F.note = val(ID, 2), nil, nil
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
local function find()
	if F.state ~= "idle" then return say("Farm is busy.") end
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
function act.status(parent, words)
	local l = text(parent, 13, "medium", "ink", { Text = words(), TextWrapped = true, Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	l.Visible = l.Text ~= ""
	task.spawn(function()
		while task.wait(0.2) and l.Parent do l.Text = words() l.Visible = l.Text ~= "" end
	end)
end
local seenAt, drawnBusy
local function busy() return F.state == "looking" or F.state == "trying" end
parts[ID] = function()
	read()
	if not isOn(ID) and act.active(ID) then act.halt(ID) end
	if here() and (F.changed ~= seenAt or S.open == ID and busy() ~= drawnBusy) then seenAt, drawnBusy = F.changed, busy() redraw() end
end
order[#order + 1] = ID
local sure
function special.farm(parent)
	local top = make("Frame", parent, { Size = dim(1, 0, 0, 38), LayoutOrder = nextOrder() })
	list(top, 6, true)
	local looking = busy()
	drawnBusy = looking
	chip(top, looking and "Stop looking" or "Find things", { mode = (looking or #F.groups == 0) and "acc" or "soft", order = 1 }, function() if looking then F.stop() else find() end end)
	act.status(parent, function()
		if F.state == "idle" then return "" end
		return F.state == "looking" and "Looking around" or F.state == "trying" and "Trying what works" or (F.got or 0) .. " collected" .. (F.state == "waiting" and ", waiting for more" or "")
	end)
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
local Players = game:GetService("Players")
local player, parts, order = Players.LocalPlayer, act.camera.parts, act.camera.order
local me, sweep, UP = act.player.me, act.kit.sweep, Vector3.yAxis
for _, id in { "find", "interact", "obby" } do S.on[id] = nil end
pcall(makefolder, ROOT .. "find")
local FILE = ROOT .. "find/" .. tostring(game.GameId) .. ".json"
local M = { words = {}, picks = {} }
do
	local ok, saved = pcall(function() return Http:JSONDecode(readfile(FILE)) end)
	if ok and type(saved) == "table" then for k in M do if type(saved[k]) == "table" then M[k] = saved[k] end end end
end
local function keepFile() pcall(function() writefile(FILE, Http:JSONEncode(M)) end) end
local function here(id) return not isShut and S.open == id end
local function part(id, f) parts[id] = f order[#order + 1] = id end
local known = {}
local function plain(name)
	local s = known[name]
	if s then return s end
	s = string.gsub(name, "(%l)(%u)", "%1 %2")
	s = string.gsub(s, "[%s%p]+", " ")
	s = " " .. string.lower(s)
	known[name] = s
	return s
end
local function nice(name)
	local s = name:gsub("(%l)(%u)", "%1 %2"):gsub("[%s_%-%.]+", " "):gsub("^%s+", ""):gsub("%s+$", "")
	return (s:gsub("^%l", string.upper))
end
local function has_(name, words)
	local s = plain(name)
	for _, w in words do if not s:find(" " .. w, 1, true) then return false end end
	return true
end
local function person(o)
	while o and o ~= workspace do
		if o:IsA("Model") and Players:GetPlayerFromCharacter(o) then return true end
		o = o.Parent
	end
	return o == nil
end
local function box(o)
	if o:IsA("BasePart") then return o.Position, o.Size end
	if o:IsA("Attachment") then return o.WorldPosition, Vector3.one end
	if o:IsA("Model") then local cf, size = o:GetBoundingBox() if size.Magnitude > 0.05 then return cf.Position, size end end
end
local ray, room = RaycastParams.new(), OverlapParams.new()
ray.RespectCanCollide, room.RespectCanCollide = true, true
local function feet(h, r) return h.HipHeight + r.Size.Y / 2 end
local function nextTo(o)
	local h, r = me()
	local p, size = box(o)
	if not h or not p then return end
	local skip = { player.Character }
	ray.FilterDescendantsInstances, room.FilterDescendantsInstances = skip, skip
	local way = (r.Position - p) * Vector3.new(1, 0, 1)
	way = way.Magnitude > 0.1 and way.Unit or Vector3.zAxis
	local far = math.clamp(math.max(size.X, size.Z) / 2, 0, 40) + 3
	for i = 0, 7 do
		local side = CFrame.Angles(0, (i % 2 == 0 and 1 or -1) * math.ceil(i / 2) * math.pi / 4, 0):VectorToWorldSpace(way)
		local from = p + side * far + UP * 3
		local hit = workspace:Raycast(from, -UP * (size.Y / 2 + 14), ray)
		if hit and hit.Normal.Y > 0.6 then
			local at = hit.Position + UP * (feet(h, r) + 0.2)
			if #workspace:GetPartBoundsInBox(CFrame.new(at + UP * 0.4), Vector3.new(1.8, 4, 1.8), room) == 0 then return CFrame.lookAt(at, Vector3.new(p.X, at.Y, p.Z)) end
		end
	end
	return CFrame.new(p + UP * (size.Y / 2 + feet(h, r) + 0.5))
end
local MOST = 20
local F = { words = nil, hits = {}, near = {}, stop = nil, looking = false }
local function folder(o) return o and (o:IsA("Folder") or o.ClassName == "Configuration") end
local function add(o)
	if F.hits[o] or person(o) or o:IsDescendantOf(workspace.CurrentCamera) then return end
	local a = o.Parent
	while a and a ~= workspace do if F.hits[a] then return end a = a.Parent end
	local p, size = box(o)
	if not p or size.Magnitude > 400 then return end
	local exact = plain(o.Name):gsub("[%d%s]+", "") == table.concat(F.words)
	F.hits[o] = (exact or o:FindFirstChildWhichIsA("ProximityPrompt", true) or o:FindFirstChildWhichIsA("ClickDetector", true)) and 1 or 0
end
local function check(o)
	local w = F.words
	if not w then return end
	if o:IsA("BasePart") and not o:IsA("Terrain") or o:IsA("Model") then
		if o.Name:sub(1, 7) == "Meshes/" then return end
		if has_(o.Name, w) or folder(o.Parent) and has_(o.Parent.Name, w) then add(o) end
	elseif o:IsA("ProximityPrompt") and has_(o.ActionText .. " " .. o.ObjectText, w) then
		local on_ = o:FindFirstAncestorWhichIsA("Model")
		if not on_ or on_ == workspace or select(2, box(on_)) and select(2, box(on_)).Magnitude > 60 then on_ = o:FindFirstAncestorWhichIsA("BasePart") end
		if on_ then add(on_) end
	end
end
local function forgetAll()
	if F.stop then F.stop() F.stop = nil end
	F.hits, F.near, F.looking = {}, {}, false
end
local function look_(word_)
	local w = {}
	for x in plain(word_):gmatch("%S+") do w[#w + 1] = #x > 3 and x:gsub("s$", "") or x end
	if #w == 0 then return false end
	forgetAll()
	F.words, F.word, F.looking = w, nice(word_), true
	local i = table.find(M.words, F.word)
	if i then table.remove(M.words, i) end
	table.insert(M.words, 1, F.word)
	M.words[6] = nil
	keepFile()
	local mineW = w
	F.stop = sweep(check, function() if F.words == mineW then F.looking = false end end)
	return true
end
local seen_, seenAt = {}, -100
local function useful()
	if os.clock() - seenAt < 20 then return seen_ end
	seenAt = os.clock()
	local n, l = {}, {}
	local function count(name) if name and #name > 2 and #name < 22 and not name:match("^%d") then name = nice((name:gsub("[%d_]+$", ""))) if #name > 2 then n[name] = (n[name] or 0) + 1 end end end
	for _, o in workspace:GetDescendants() do
		if o:IsA("ProximityPrompt") then count(o.ObjectText ~= "" and o.ObjectText or nil)
		elseif o:IsA("ClickDetector") then local m_ = o.Parent if m_ and m_:IsA("BasePart") and m_.Name ~= "Part" and m_.Name ~= "MeshPart" then count(m_.Name) end
		elseif o:IsA("Tool") and not person(o) then count(o.Name) end
	end
	for name in n do l[#l + 1] = name end
	table.sort(l, function(a, b) if n[a] ~= n[b] then return n[a] > n[b] end return a < b end)
	seen_ = l
	return l
end
local marks = {}
for i = 1, MOST do
	local tag = make("Frame", act.hud, { AnchorPoint = Vector2.new(0.5, 1), Size = px(0, 26), AutomaticSize = AUTO.X, Visible = false, ZIndex = 0 })
	surface(tag, 0.5, "edit")
	local l = text(tag, 13, "semi", "ink", { AutomaticSize = AUTO.X, Size = dim(0, 0, 1, 0) })
	make("UIPadding", l, { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9) })
	local glow = make("Highlight", gui, { Enabled = false, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, FillTransparency = 0.6 })
	bind(function() glow.FillColor, glow.OutlineColor = L.acc, WHITE end)
	marks[i] = { tag = tag, word = l, glow = glow }
end
local function hide() for _, m in marks do m.tag.Visible, m.glow.Enabled, m.glow.Adornee, m.o = false, false, nil, nil end end
act.run.find = {
	start = function()
		if not F.word and not M.words[1] then say("Type what you want to find first.") return false end
		return look_(F.word or M.words[1])
	end,
	stop = function() forgetAll() hide() end,
}
local sortedAt = 0
part("find", function()
	if not act.active("find") then return end
	local _, r = me()
	local cam = workspace.CurrentCamera
	if os.clock() - sortedAt > 0.3 then
		sortedAt = os.clock()
		local from, l = r and r.Position or cam.CFrame.Position, {}
		for o in F.hits do
			local p, size = nil, nil
			if o:IsDescendantOf(workspace) and not person(o) then p, size = box(o) end
			if p then l[#l + 1] = { o = o, p = p, top = p + UP * (size.Y / 2 + 0.5), d = (p - from).Magnitude } elseif not o.Parent then F.hits[o] = nil end
		end
		table.sort(l, function(a, b) return a.d < b.d end)
		local kept = {}
		for _, x in l do
			local same
			for _, y in kept do
				local d = (y.p - x.p).Magnitude
				if d < 5 or d < 9 and y.o.Name == x.o.Name then same = y break end
			end
			if not same then kept[#kept + 1] = x
			elseif F.hits[same.o] == 0 and F.hits[x.o] > 0 then same.o, same.p, same.top, same.d = x.o, x.p, x.top, x.d end
			if #kept >= 200 then break end
		end
		table.sort(kept, function(a, b) local x, y = F.hits[a.o], F.hits[b.o] if x ~= y then return x > y end return a.d < b.d end)
		l = kept
		F.near = l
		for i, m in marks do
			local x = l[i]
			m.o = x
			m.glow.Adornee, m.glow.Enabled = x and x.o or nil, x ~= nil and act.hud.Visible
			if x then m.word.Text = nice(x.o.Name) .. "  " .. math.round(x.d) end
		end
	end
	for _, m in marks do
		local q = m.o and cam:WorldToViewportPoint(m.o.top)
		m.tag.Visible = q ~= nil and q.Z > 0
		if m.tag.Visible then m.tag.Position = px(q.X, q.Y) end
	end
end)
local function findNow(word_)
	if not look_(word_) then return say("Type what you want to find first.") end
	if not act.active("find") then if act.begin("find") then S.on.find = true save() end end
	apply()
	redraw()
end
function special.find(parent)
	local row_ = make("Frame", parent, { Size = dim(1, 0, 0, 44), LayoutOrder = nextOrder() })
	local _, b = field(row_, 0.66, "Key, chest, door", { Size = dim(1, -84, 1, 0) })
	b.Text = F.word or ""
	local go = chip(row_, "Find", { h = 44, mode = "acc", pad = 20 }, function() findNow(b.Text) end)
	go.AnchorPoint, go.Position = Vector2.new(1, 0), UDim2.fromScale(1, 0)
	b.FocusLost:Connect(function(enter) if enter then findNow(b.Text) end end)
	local box_ = make("Frame", parent, { Size = dim(1, 0, 0, 38), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	list(box_, 5, true, { Wraps = true })
	local n, had = 0, {}
	for _, l in { M.words, useful() } do for _, w in l do
		if n < 9 and not had[w:lower()] then
			had[w:lower()] = true n += 1
			chip(box_, w, { order = n, mode = function() return act.active("find") and F.word == w and "acc" or "soft" end }, function() findNow(w) end)
		end
	end end
	box_.Visible = n > 0
	act.status(parent, function()
		if not act.active("find") then return "" end
		return #F.near == 0 and (F.looking and "Looking around" or "Nothing found. Try another word.") or (#F.near >= 200 and "Over 200" or #F.near) .. " found. Click one to go there."
	end)
	local lines = {}
	for i = 1, 6 do
		local line = make("TextButton", parent, { Size = dim(1, 0, 0, 38), LayoutOrder = nextOrder(), Visible = false })
		surface(line, 0.55, "soft")
		local name = text(line, 14, "medium", "ink", { Position = px(14, 0), Size = dim(1, -110, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd })
		local far = text(line, 14, "normal", "dim", { AnchorPoint = Vector2.new(1, 0), Position = dim(1, -14, 0, 0), Size = dim(0, 90, 1, 0), TextXAlignment = Enum.TextXAlignment.Right })
		local it = { b = line, name = name, far = far }
		press(line, function()
			local o = it.o
			if not o or not o.Parent then return end
			local cf = nextTo(o)
			if cf and act.travel(cf) then say("You are at " .. nice(o.Name) .. ".") end
		end)
		lines[i] = it
	end
	task.spawn(function()
		while parent.Parent do
			local held = os.clock() - clickedAt < 0.3
			for i, it in lines do
				local x = act.active("find") and F.near[i]
				if not held then it.o = x and x.o end
				it.b.Visible = x ~= nil and x ~= false
				if x then it.name.Text, it.far.Text = nice(x.o.Name), math.round(x.d) .. " away" end
			end
			task.wait(0.3)
		end
	end)
end
local GOOD = { "collect", "pick", "grab", "take", "loot", "harvest", "gather", "claim", "search" }
local BAD = { "buy", "purchase", "sell", "pay", "trade", "donate", "gift", "unlock", "upgrade", "rebirth", "reset", "delete", "remove", "leave", "exit", "quit", "vip", "gamepass", "teleport", "start", "vote", "price", "cost" }
local CHEST = { "chest", "crate", "box", "present", "drawer", "locker" }
local function anyOf(s, words) for _, w in words do if s:find(" " .. w, 1, true) then return true end end return false end
local I = { all = {}, kinds = {}, list = {}, count = 0, at = {}, changed = 0 }
local function kindOf(p)
	local a, o = p.ActionText, p.ObjectText
	if o == "" then local on_ = p:FindFirstAncestorWhichIsA("Model") on_ = on_ and on_ ~= workspace and on_ or p.Parent o = on_ and nice(on_.Name) or "" end
	local name = a == "" and o or o == "" and a or a .. " (" .. o .. ")"
	return (name:gsub("%d[%d,%.]*", "#")), name, a .. " " .. o
end
local function robuxy(s) return s:lower():find("robux", 1, true) ~= nil or s:find("R$", 1, true) ~= nil or s:find(utf8.char(0xE002), 1, true) ~= nil end
local function note(p)
	if not p:IsA("ProximityPrompt") or I.all[p] or person(p) then return end
	local id, name, words = kindOf(p)
	if name == "" then return end
	local k = I.kinds[id]
	if not k then
		local s = plain(words)
		local safe = not anyOf(s, BAD) and not words:find("%$") and (anyOf(s, GOOD) or s:find(" open", 1, true) ~= nil and anyOf(s, CHEST))
		k = { id = id, name = name, n = 0, safe = safe, never = robuxy(words) }
		if k.never then return end
		I.kinds[id] = k
		I.list[#I.list + 1] = k
		I.changed += 1
	end
	k.n += 1
	I.all[p] = k
end
local function on_(k) local x = M.picks[k.id] if x == nil then return k.safe end return x end
local function know() if not I.stop then I.stop = sweep(note) end end
local function where(p) local a = p.Parent local q = a and box(a) return q end
local pressing = false
local function pressIt(p)
	pressing = true
	task.spawn(function()
		local done_ = false
		local c = p.Triggered:Connect(function() done_ = true end)
		if fireproximityprompt then pcall(fireproximityprompt, p) task.wait(0.12) end
		if not done_ and p.Parent and p.Enabled then
			pcall(p.InputHoldBegin, p)
			local e = os.clock() + p.HoldDuration + 0.1
			while os.clock() < e and act.active("interact") do task.wait() end
			pcall(p.InputHoldEnd, p)
			task.wait(0.05)
		end
		c:Disconnect()
		if done_ then I.count += 1 end
		pressing = false
	end)
end
act.run.interact = { start = function() know() I.count, I.at = 0, {} end, stop = function() end }
local askedAt, drawn = 0, 0
part("interact", function()
	if here("interact") then know() if I.changed ~= drawn and os.clock() - askedAt > 1 then askedAt, drawn = os.clock(), I.changed redraw() end end
	if not act.active("interact") or pressing or os.clock() - askedAt < 0.1 then return end
	askedAt = os.clock()
	if act.clicks.menus() or act.clicks.robux() or UIS:GetFocusedTextBox() then return end
	local h, r = me()
	if not h or h.SeatPart then return end
	local again, best, dist = val("interact", 1) == "Again and again", nil, math.huge
	for p, k in I.all do
		if not p.Parent then I.all[p], I.at[p] = nil, nil k.n -= 1 continue end
		local q = on_(k) and where(p)
		if not q then continue end
		local d = (q - r.Position).Magnitude
		if d > p.MaxActivationDistance then if d > p.MaxActivationDistance + 3 then I.at[p] = nil end continue end
		if not p.Enabled or d >= dist or I.at[p] and (not again or os.clock() - I.at[p] < 0.6) or robuxy(p.ActionText .. p.ObjectText) then continue end
		if p.RequiresLineOfSight then
			ray.FilterDescendantsInstances = { player.Character, p:FindFirstAncestorWhichIsA("Model") ~= workspace and p:FindFirstAncestorWhichIsA("Model") or p.Parent }
			if workspace:Raycast(r.Position + UP, q - r.Position - UP, ray) then continue end
		end
		best, dist = p, d
	end
	if best then I.at[best] = os.clock() pressIt(best) end
end)
function special.interact(parent)
	know()
	drawn = I.changed
	act.status(parent, function() return act.active("interact") and (I.count == 0 and "On. Close Zeko and walk past things." or I.count .. " pressed") or "" end)
	local l = table.clone(I.list)
	for i = #l, 1, -1 do if l[i].n < 1 then table.remove(l, i) end end
	table.sort(l, function(a, b) local x, y = on_(a), on_(b) if x ~= y then return x end if a.n ~= b.n then return a.n > b.n end return a.id < b.id end)
	text(parent, 13, "normal", "dim", { Text = #l == 0 and "No E buttons near you yet." or "Click what Zeko may press. Only in this game.", TextWrapped = true, Size = dim(1, 0, 0, 0), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	if #l == 0 then return end
	local box_ = make("Frame", parent, { Size = dim(1, 0, 0, 38), AutomaticSize = AUTO.Y, LayoutOrder = nextOrder() })
	list(box_, 5, true, { Wraps = true })
	for i, k in l do
		if i > 30 then break end
		chip(box_, #k.name > 44 and k.name:sub(1, 42) .. ".." or k.name, { order = i, mode = function() return on_(k) and "acc" or "soft" end }, function() M.picks[k.id] = not on_(k) keepFile() runBinds() end)
	end
end
local STAGE = { "checkpoint", "check point", "stage", "spawn", "level", "flag" }
local STRONG = { "checkpoint", "check point", "stage" }
local OTHER = { "vehicle", "car", "race", "track", "parking", "job", "delivery", "mob", "enemy", "enemies", "zombie", "npc", "item", "shop", "plot", "house", "boat", "pet" }
local O = { set = nil, at = nil, all = false, busy = false }
local function numberOf(o)
	for _, a in { "Stage", "StageNumber", "Checkpoint", "CheckpointNumber", "Level", "Number", "Index" } do local x = tonumber(o:GetAttribute(a)) if x then return x end end
	return tonumber(o.Name:match("%d+"))
end
local function staged(o) return anyOf(plain(o.Name), STAGE) end
local function pad(o)
	if o:IsA("BasePart") then return math.max(o.Size.X, o.Size.Z) <= 120 and o or nil end
	local touch, named
	for _, d in o:GetDescendants() do
		if d:IsA("SpawnLocation") then return d end
		if d:IsA("BasePart") then
			if not named and (staged(d) or anyOf(plain(d.Name), { "pad", "hitbox", "touch", "trigger" })) then named = d end
			if not touch and d:FindFirstChildWhichIsA("TouchTransmitter") and not anyOf(plain(d.Name), { "kill", "lava" }) then touch = d end
		end
	end
	if named or touch then return named or touch end
	local _, size = box(o)
	return size and math.max(size.X, size.Z) < 60 and (o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)) or nil
end
local function stat()
	local l = player:FindFirstChild("leaderstats")
	for _, x in l and l:GetChildren() or {} do if x:IsA("ValueBase") and anyOf(plain(x.Name), { "stage", "checkpoint", "level", "cp" }) and tonumber(x.Value) then return tonumber(x.Value) end end
end
local function scanObby()
	local sets, same = {}, {}
	local function put_(key, n, o)
		local s = sets[key] or { l = {}, n = 0, spawns = 0, strong = anyOf(plain(key.Name), STRONG), no = false }
		if not sets[key] then local a = key while a and a ~= workspace do if anyOf(plain(a.Name), OTHER) then s.no = true end a = a.Parent end end
		sets[key] = s
		s.strong = s.strong or anyOf(plain(o.Name), STRONG)
		if not s.l[n] then s.l[n] = o s.n += 1 if o:IsA("SpawnLocation") then s.spawns += 1 end end
	end
	for i, o in workspace:GetDescendants() do
		if i % 6000 == 0 then task.wait() end
		if not (o:IsA("BasePart") or o:IsA("Model")) or not o.Parent then continue end
		local up = o.Parent
		local mine = staged(o)
		local n = numberOf(o)
		if n and (mine or up ~= workspace and staged(up)) then put_(up, n, o)
		elseif mine and not n then
			local m = up ~= workspace and numberOf(up)
			if m and up.Parent then put_(up.Parent, m, o) elseif anyOf(plain(o.Name), STRONG) and not anyOf(plain(up.Name), OTHER) then same[up] = same[up] or {} table.insert(same[up], o) end
		end
	end
	local best, score
	local counted = stat() ~= nil
	for _, s in sets do local pads = s.spawns > s.n / 2 local x = s.n * (pads and 1.5 or 1) * (s.strong and 2 or 1) if s.n >= 3 and not s.no and (s.strong or pads or counted) and (not score or x > score) then best, score = s.l, x end end
	if not best then
		local most
		for _, l in same do if #l >= 3 and #l <= 400 and (not most or #l > #most) then most = l end end
		local _, r = me()
		if most and r then
			best = {}
			local left, p = table.clone(most), r.Position
			while #left > 0 do
				local k, d
				for i, o in left do local q = box(o) local far = q and (q - p).Magnitude or math.huge if not d or far < d then k, d = i, far end end
				local o = table.remove(left, k)
				best[#best + 1], p = o, box(o) or p
			end
		end
	end
	local list_ = {}
	for n, o in best or {} do local p = pad(o) if p then list_[#list_ + 1] = { n = n, o = p } end end
	table.sort(list_, function(a, b) return a.n < b.n end)
	O.set, O.when = #list_ >= 3 and list_ or nil, os.clock()
end
local function current()
	local s, l = stat(), O.set
	if not l then return end
	if s and s >= l[1].n - 1 and s <= l[#l].n then return s, true end
	if O.at then return O.at end
	local _, r = me()
	local best, d
	for _, x in r and l or {} do local far = (x.o.Position - r.Position).Magnitude if not d or far < d then best, d = x.n, far end end
	return best or l[1].n
end
local function following() local c = current() for _, x in O.set or {} do if x.n > c then return x end end end
local function goTo(x)
	local h, r = me()
	if not h then return false end
	local p, at = x.o, nil
	if p.CanCollide then at = p.Position + UP * (p.Size.Y / 2 + feet(h, r) + 0.6)
		if math.abs(p.CFrame.UpVector.Y) < 0.9 then at = p.Position + UP * (p.ExtentsSize.Y / 2 + feet(h, r) + 0.6) end
	else
		ray.FilterDescendantsInstances = { player.Character }
		local hit = workspace:Raycast(p.Position, -UP * (p.ExtentsSize.Y / 2 + 8), ray)
		at = hit and hit.Position + UP * (feet(h, r) + 0.3) or p.Position
	end
	local had = stat()
	if not act.travel(CFrame.new(at) * r.CFrame.Rotation) then return false end
	task.wait(0.25)
	h, r = me()
	if not h then return false end
	if firetouchinterest then pcall(firetouchinterest, r, p, 0) task.wait() pcall(firetouchinterest, r, p, 1) end
	local e = os.clock() + 1.5
	repeat
		task.wait(0.05)
		h, r = me()
		if had and (stat() or 0) >= x.n then O.at = x.n return true end
	until os.clock() > e or not h or not had and os.clock() > e - 1.1
	if not h or (r.Position - at).Magnitude > 35 then return false, "The game put you back." end
	if had and (stat() or 0) <= had then return false, "The game doesn't count this one." end
	O.at = x.n
	return true
end
local function step()
	if O.busy then return end
	O.busy = true
	task.spawn(function()
		local ok, err = pcall(function()
			if not O.set or os.clock() - O.when > 6 then scanObby() end
			if not O.set then return say("No checkpoints found in this game.") end
			local x = following()
			if not x then return say("That was the last checkpoint.") end
			local good, why = goTo(x)
			if good then say("Checkpoint " .. x.n .. ".") elseif why then say(why) end
		end)
		O.busy = false
		if not ok then warn("Zeko obby: " .. tostring(err)) end
	end)
end
local function doAll()
	if O.busy then return end
	local was = isOn("obby")
	S.on.obby, O.all, O.busy = true, true, true
	save()
	task.spawn(function()
		local fails, words = 0, nil
		local ok, err = pcall(function()
			scanObby()
			while O.all and alive do
				if not O.set then words = "No checkpoints found in this game." break end
				local x = following()
				if not x then scanObby() x = O.set and following() end
				if not x then words = "That was the last checkpoint." break end
				local good, why = goTo(x)
				if good then fails = 0 else
					fails += 1
					local e = os.clock() + 8
					while not me() and os.clock() < e and O.all do task.wait(0.2) end
					if fails >= 3 then words = (why or "It doesn't work here.") .. " Try a longer wait." break end
				end
				local e = os.clock() + val("obby", 2)
				while O.all and os.clock() < e do task.wait(0.05) end
			end
		end)
		O.all, O.busy = false, false
		if not was and isOn("obby") then S.on.obby = false save() apply() end
		if not ok then warn("Zeko obby: " .. tostring(err)) end
		if words then say(words) end
		if here("obby") then redraw() end
	end)
	apply()
	redraw()
end
act.run.obby = { once = step }
part("obby", function() if O.all and not isOn("obby") then O.all = false end end)
function special.obby(parent)
	if not O.set and not O.busy then O.busy = true task.spawn(function() pcall(scanObby) O.busy = false O.looked = true end) end
	act.status(parent, function()
		if not O.set then return O.looked and "No checkpoints found in this game." or "Looking for checkpoints" end
		return "Checkpoint " .. (current() or 0) .. " of " .. O.set[#O.set].n
	end)
	local top = make("Frame", parent, { Size = dim(1, 0, 0, 38), LayoutOrder = nextOrder() })
	list(top, 6, true)
	chip(top, "Next checkpoint", { mode = "acc", order = 1 }, step)
	chip(top, O.all and "Stop" or "Do them all", { order = 2 }, function() if O.all then O.all = false redraw() else doAll() end end)
end
act.found = { F = F, I = I, O = O, M = M, look = look_, findNow = findNow, nextTo = nextTo, note = note, picked = on_, scanObby = scanObby, following = following, current = current, step = step, doAll = doAll, marks = marks }
act.off[#act.off + 1] = function() O.all = false forgetAll() if I.stop then I.stop() end end
end) into = binds if not ok then warn("Zeko page z-find.lua: " .. tostring(err)) end end
do local ok, err = pcall(function()
local Players, V, Paths = game:GetService("Players"), game:GetService("VirtualInputManager"), game:GetService("PathfindingService")
local player, Car, Clicks, FLAT, UP = Players.LocalPlayer, act.car, act.clicks, Vector3.new(1, 0, 1), Vector3.yAxis
local parts, order = act.camera.parts, act.camera.order
local ID, REC = "macros", "macrorec"
local WALK, CAR, FLY = 0, 1, 2
local FILE = ROOT .. "macros/" .. tostring(game.GameId) .. ".json"
pcall(makefolder, ROOT .. "macros")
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
S.on[ID] = nil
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
local function body()
	local h, r = me()
	if not h then return end
	local c = h.SeatPart and Car.find()
	if c and not c.fixed then return CAR, c.root, h, c end
	return act.player.flying() and FLY or WALK, r, h
end
local function menus() return Clicks.menus() end
local MOVE = { W = 1, A = 1, S = 1, D = 1, Up = 1, Down = 1, Left = 1, Right = 1, Space = 1 }
local NEVER = { Unknown = 1, Escape = 1, Slash = 1, LeftMeta = 1, RightMeta = 1, Print = 1 }
local function own(name)
	if NEVER[name] then return true end
	for _, id in { "menukey", "barskey", "wheelkey", "freemouse" } do if act.code(id).Name == name then return true end end
	for id, f in feats do for i, o in f.o do if o.type == "key" and val(id, i - 1) == name and not (f.fixed and id ~= "alloff") and act.ready(id) then return true end end end
	return false
end
local rec
local function r2(x) return math.round(x * 100) / 100 end
local function buttonAt(m)
	local top = player:FindFirstChildOfClass("PlayerGui")
	local ok, all = pcall(function() return top:GetGuiObjectsAtPosition(m.X, m.Y - INSET) end)
	for _, o in ok and all or {} do
		if o:IsA("GuiButton") then
			local way, up, down = {}, o, top
			while up and up ~= top do table.insert(way, 1, up.Name) up = up.Parent end
			for _, n in way do down = down and down:FindFirstChild(n) end
			return down == o and way or nil
		end
	end
end
local function stamp(e) if rec then e[1] = r2(os.clock() - rec.from) table.insert(rec.e, e) return e end end
on(UIS.InputBegan, function(input)
	if not rec or menus() or UIS:GetFocusedTextBox() then return end
	local kind = input.UserInputType
	if kind == Enum.UserInputType.Keyboard then
		local name = input.KeyCode.Name
		if name == "Space" and rec.mode == WALK then table.insert(rec.j, r2(os.clock() - rec.from)) end
		if own(name) and not MOVE[name] then return end
		local moves = MOVE[name] or (name == "Q" or name == "E" or name == "LeftShift") and (rec.mode == FLY or rec.mode == CAR and Car.flying() ~= nil)
		rec.down[name] = stamp({ 0, "k", name, 1, moves and 1 or nil })
	elseif kind == Enum.UserInputType.MouseButton1 then
		local now, r = os.clock(), rec
		Run.RenderStepped:Wait()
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
		for _ = 1, 2 do Run.RenderStepped:Wait() end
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
	local mode, root, _, c = body()
	if not mode then return end
	rec.mode = mode
	local now, last = os.clock() - rec.from, rec.p[#rec.p]
	if last and now - last[1] < 0.1 or #rec.p > 20000 then return end
	local p, cam, look = root.Position, workspace.CurrentCamera.CFrame, c and Car.look(c) or root.CFrame.LookVector
	local pitch, yaw = cam:ToEulerAnglesYXZ()
	if last then
		local moved = (p - Vector3.new(last[2], last[3], last[4])).Magnitude > 0.3
		local turned = math.abs(math.atan2(math.sin(yaw - last[5]), math.cos(yaw - last[5]))) + math.abs(pitch - last[6]) > 0.03
		if not moved and not turned and mode == last[7] then return end
		if now - last[1] > 0.25 then local q = table.clone(last) q[1] = r2(now - 0.1) table.insert(rec.p, q) end
	end
	table.insert(rec.p, { r2(now), r2(p.X), r2(p.Y), r2(p.Z), r2(yaw), r2(pitch), mode, r2(look.X), r2(look.Y), r2(look.Z) })
end
local function finish(r)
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
	if last == 0 then return end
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
	local ok = keepFile()
	S.page, S.open = "controls", ID
	task.defer(function() say(ok and "Saved. You can give it a name." or "The macro could not be saved.") apply() redraw() end)
end }
local function at(m, t)
	local p, lo, hi = m.p, 1, #m.p
	while hi - lo > 1 do local k = (lo + hi) // 2 if p[k][1] <= t then lo = k else hi = k end end
	local a, b = p[lo], p[hi]
	local k = hi == lo and 0 or math.clamp((t - a[1]) / math.max(b[1] - a[1], 1e-3), 0, 1)
	return Vector3.new(a[2], a[3], a[4]):Lerp(Vector3.new(b[2], b[3], b[4]), k), a, b, k
end
local function nearestTime(m, p, from, to)
	local best, d = from, math.huge
	for t = from, to, 0.1 do local x = (at(m, t) - p).Magnitude if x < d then best, d = t, x end end
	return best, d
end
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
	keepFile()
	if words then task.defer(say, words) end
end
local function again() if pl.early then pl.early.ok = math.min(pl.early.ok + 1, 9) pl.early = nil end pl.t, pl.ei, pl.ji, pl.used, pl.way, pl.tried, pl.fails, pl.best, pl.back = 0, 1, 1, {}, nil, {}, 0, nil, false end
act.run[ID] = { start = function()
	local m = picked()
	if not m then say("Record a macro first.") return false end
	local mode, root = body()
	if not mode then return false end
	if not m.still and val(ID, 4) == "Walk" and (at(m, 0) - root.Position).Magnitude > 600 then say("Go closer to where the macro starts.") return false end
	act.halt(REC)
	for _, id in { "autowalk", "fly", "freecam" } do act.halt(id) end
	if Car.stopRoute then Car.stopRoute() end
	if Car.stopShow then Car.stopShow() end
	Car.drop()
	pl = { m = m, loops = 0, held = {}, sent = {}, free = false, stuck = 0 }
	again()
end, stop = function() quit() end }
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
		return false
	end
	local to = pl.aim
	pl.aim = nil
	if Clicks.onButton(to, e[6]) then return true end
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
local function hands()
	if UIS:GetFocusedTextBox() or menus() then return false end
	for k in MOVE do
		if UIS:IsKeyDown(Enum.KeyCode[k]) and not pl.held[k] and os.clock() - (pl.sent[k] or 0) > 0.3 and os.clock() > (pl.tapped or 0) then return true end
	end
	return false
end
local FOOT, WING = { "jump", "around", "again", "left", "right", "back" }, { "up", "left", "right", "back" }
local function spotNear(p, far, mode)
	for i, s in pl.m.l do if s.mode == mode and ((s.p and Vector3.new(s.p[1], s.p[2], s.p[3]) or p + UP * 1e4) - p).Magnitude < far then return s, i end end
end
local function begin(k, p, early) pl.way = { k = k, at = os.clock(), from = p, early = early, t = pl.t } pl.best = nil end
local function stuck(p, mode)
	local s, i = spotNear(p, mode == WALK and 6 or 30, mode)
	if s and pl.early == s and os.clock() - pl.earlyAt < 4 then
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
local function walk(h, r, to, look)
	local d = to - r.Position
	local f = d * FLAT
	if f.Magnitude > 0.3 then h:Move(f.Unit * math.min(f.Magnitude / 1.2, 1))
	else h:Move(look and math.abs(d.Y) > 1.5 and h:GetState() == Enum.HumanoidStateType.Climbing and look or Vector3.zero) end
end
local function around(w, h, r)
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
		if w.k == "again" and not w.goal then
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
	if off > 9 and not pl.back then begin("around", p) pl.way.join = true return false end
	walk(h, r, to, Vector3.new(a[8], 0, a[10]))
	if off > 3 then if noGain(off, 0.8) then stuck(p, WALK) end return false end
	pl.best = nil
	if not pl.back then
		while m.j[pl.ji] and m.j[pl.ji] <= pl.t do h.Jump = true pl.ji += 1 end
		ahead(p, WALK)
	end
	return true, math.clamp((3.4 - off) / 1.4, 0, 1)
end
local function pushed(dt, mode, root, h, c)
	local m, p = pl.m, root.Position
	if mode == CAR and not pl.rig then pl.tapped = os.clock() + 0.6 if not Car.awake(c) then return false end end
	if pl.rig and pl.rig.root ~= root then unrig() end
	if not pl.rig then pl.rig, pl.vel = Car.rig(root, c and c.turn), root.AssemblyLinearVelocity if mode ~= CAR then pl.stand = h end end
	if not pl.rig.go.Parent then quit("The game stopped the macro.") return false end
	if pl.stand then act.hold(h, "PlatformStand", true) elseif root.Anchored then root.Anchored = false end
	local dir = pl.back and -1 or 1
	local here, a, b, k = at(m, pl.t)
	local gap = here - p
	local off, limit = gap.Magnitude, mode == CAR and 14 or 8
	local pace = (at(m, math.clamp(pl.t + dir * 0.1, 0, m.long)) - at(m, math.clamp(pl.t - dir * 0.1, 0, m.long))) * 5 * val(ID, 3)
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
		pl.look = (pl.look or c and Car.look(c) or root.CFrame.LookVector):Lerp(look.Unit, Car.soft(dt, 10))
		if pl.look.Magnitude > 0.1 and math.abs(pl.look.Unit.Y) < 0.98 then pl.rig.face.CFrame = CFrame.lookAt(Vector3.zero, pl.look) end
	end
	return go ~= false, go
end
local function put_(mode, root, h, c)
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
		if a[7] == CAR and mode ~= CAR or a[7] ~= CAR and mode == CAR then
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
	pl.t += dt * val(ID, 3) * (type(k) == "number" and k or 1) * (pl.back and -1 or 1)
	if pl.okAt and os.clock() - pl.okAt > 3 then pl.okAt, pl.fails, pl.tried = nil, 0, {} end
	if pl.back and pl.t <= 0 then return again() end
	if pl.t < m.long or m.e[pl.ei] then return end
	pl.loops += 1
	release()
	local most, wait_ = val(ID, 1), val(ID, 2)
	if most > 0 and pl.loops >= most then return quit("The macro is done.") end
	if wait_ > 0 then pl.rest = os.clock() + wait_ end
	local far = not m.still and (at(m, 0) - root.Position).Magnitude or 0
	pl.wasBack = false
	again()
	if far > 6 then
		if val(ID, 4) == "Teleport" then unrig() put_(mode, root, h, c)
		elseif mode ~= WALK and far > 30 then pl.back, pl.t = true, m.long end
	end
end
local function step(dt, late)
	if not pl then return end
	local mode, root, h, c = body()
	if not mode then if not pl.dead then pl.dead = true release() unrig() end return end
	if pl.dead then pl.dead = nil again() say("You died, so the macro starts again.") end
	local foot = pl.m.still or mode == WALK and at(pl.m, pl.t) and select(2, at(pl.m, pl.t))[7] ~= FLY
	if foot ~= late then return end
	if hands() then
		if pl.free then
			if val(ID, 5) == "Stop" then return quit("You took over.") end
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
local function time_(s) s = math.floor(s) return string.format("%d:%02d", s // 60, s % 60) end
parts[ID] = function(dt)
	if rec then if isShut then sample() else act.halt(REC) end end
	if not isOn(ID) then if pl then act.halt(ID) end return end
	safe(dt, true)
	if pl and val(ID, 6) == "On" and not pl.hands and not pl.dead and not act.camera.flying() and not UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
		local cam = workspace.CurrentCamera
		if cam.CameraType == Enum.CameraType.Custom then
			local _, a, b, k = at(pl.m, pl.t)
			local turn = math.atan2(math.sin(b[5] - a[5]), math.cos(b[5] - a[5]))
			local mid, far = cam.Focus.Position, (cam.CFrame.Position - cam.Focus.Position).Magnitude
			cam.CFrame = CFrame.new(mid) * CFrame.fromEulerAnglesYXZ(a[6] + (b[6] - a[6]) * k, a[5] + turn * k, 0) * CFrame.new(0, 0, far)
		end
	end
end
order[#order + 1] = ID
local function playing()
	if not pl then return "" end
	local most = val(ID, 1)
	local what = pl.dead and "Waiting" or pl.hands and "Paused" or pl.told and "Sit in your car" or pl.way and not pl.way.early and not pl.way.join and "Getting unstuck" or pl.rest and "Waiting" or pl.back and "Going back" or math.floor(math.clamp(pl.t / pl.m.long, 0, 1) * 100) .. "%"
	return (most == 1 and "" or pl.loops + 1 .. (most > 0 and " of " .. most or "") .. "  ") .. what
end
local sure
local WAYS = { [WALK] = "walking", [CAR] = "driving", [FLY] = "flying" }
function special.macros(parent)
	local now = picked()
	local top = make("Frame", parent, { Size = dim(1, 0, 0, 38), LayoutOrder = nextOrder() })
	list(top, 6, true)
	chip(top, "Record a new one", { mode = not now and "acc" or "soft", order = 1 }, function()
		if not isShut then shut(true) end
		if act.begin(REC) then say("Recording. Open Zeko to stop.") end
	end)
	if not now then return end
	act.status(parent, playing)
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
		if rename(now, name.Text) then redraw() end
	end
	chip(both, "Rename", { h = 44, order = 1 }, renamed)
	task.defer(fit)
	name.FocusLost:Connect(function(enter) if enter then renamed() end end)
	chip(both, sure == now and "Sure?" or "Delete", { h = 44, order = 2 }, function()
		if sure ~= now then sure = now return redraw() end
		sure = nil
		act.halt(ID)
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
if game.GameId ~= 1202096104 then return end
local ID = "delivery"
local RS, parts, order = game:GetService("ReplicatedStorage"), act.camera.parts, act.camera.order
local me, Rem = game:GetService("Players").LocalPlayer, RS:WaitForChild("Remotes", 10)
local MODE = { Easy = "Safe", Hard = "HighRisk" }
local LEAST = 10.8
local s, last, run = nil, nil, 0
local doing, done, money, least, best = "", 0, 0, LEAST, nil
on(Rem.DeliveryStateChanged.OnClientEvent, function(x) s = x end)
on(Rem.DeliveryCompleted.OnClientEvent, function(x) last = x end)
local function send(name, ...) Rem[name]:FireServer(...) end
local function root() local _, r = act.player.me() return r end
local function comma(n) local t = tostring(math.floor(n)) repeat local k t, k = t:gsub("^(%d+)(%d%d%d)", "%1,%2") until k == 0 return t end
local function work(n)
	local function live() return n == run end
	local function wait_(sec, f)
		local till = os.clock() + sec
		while live() do
			if f and f() then return true end
			if os.clock() > till then return false end
			task.wait(0.05)
		end
		return false
	end
	local function hum() local c = me.Character return c and c:FindFirstChildOfClass("Humanoid") end
	local function out()
		local h = hum()
		if not h then return false end
		for try = 1, 3 do
			local seat = h.SeatPart
			if not seat then return true end
			if try == 2 and seat:IsA("VehicleSeat") then seat:Sit(h) wait_(0.4) end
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
	local ahead
	local function load(p)
		if ahead == p then return end
		ahead = p
		task.spawn(function() pcall(me.RequestStreamAroundAsync, me, p, 5) end)
	end
	local function ask(p)
		for _, x in game:GetService("CollectionService"):GetTagged("DeliveryLocation") do
			if x:IsA("BasePart") and (x.Position - p).Magnitude < 1 then send("DeliveryLocationInteracted", x) return end
		end
	end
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
				wait_(1.2)
				go(p)
				since, again = os.clock(), os.clock() + 0.35
			elseif r and (r.Position - p).Magnitude > 20 then go(p) end
			task.wait(0.05)
		end
		return live() and ready()
	end
	local function job(want)
		if not s then
			local x = act.delivery.ask(function() return require(RS.Modules.Client.Jobs.Tasks.DeliveryJobTask).GetCurrentDeliveryState() end)
			if not s and type(x) == "table" and x.ItemsCarried then s = x end
		end
		if s and s.DeliveryMode == want then return true end
		if s and s.ItemsCarried > 0 then return true end
		if me.Team and me.Team.Name == "Delivery Driver" then
			if not s then send("SetDeliveryMode", want == "Safe" and "HighRisk" or "Safe") wait_(1.2) end
			send("SetDeliveryMode", want)
		else
			send("RequestStartJobSession", "Delivery", "jobPad", want)
		end
		if wait_(3, function() return s and s.DeliveryMode == want end) then return true end
		local near, far = nil, math.huge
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
		local want, tow = MODE[val(ID, 1)], val(ID, 2) == "On"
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
act.delivery = {}
function act.delivery.ask(f)
	local got, ended
	task.spawn(function() local ok, x = pcall(f) got, ended = ok and x or nil, true end)
	local till = os.clock() + 6
	while not ended and os.clock() < till do task.wait(0.05) end
	return got
end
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
			local semi = okt and tostring(kind) == "Semi"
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
S.on[ID] = nil
parts[ID] = function() if not isOn(ID) and act.active(ID) then act.halt(ID) end end
order[#order + 1] = ID
function act.delivery.info() return { done = done, money = money, doing = doing, state = s, best = best } end
function special.delivery(parent)
	act.status(parent, function() return act.active(ID) and doing .. (done > 0 and "  |  " .. done .. " done, " .. comma(money) or "") or "" end)
end
end) into = binds if not ok then warn("Zeko page zz-driving-empire.lua: " .. tostring(err)) end end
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
local lastX, lastY
on(Run.RenderStepped, function() local m = UIS:GetMouseLocation() if m.X ~= lastX or m.Y ~= lastY then lastX, lastY = m.X, m.Y mouseMoved() end end)
on(UIS.InputEnded, function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then slide = nil if L.hold then L.hold = false apply() end if pillGrab then pillGrab = nil save() end if grab then grab = nil save() end end
	if spin and spin.held and input.KeyCode == act.code("wheelkey") then closeWheel(true) end
end)
local NUM = { [Enum.KeyCode.One] = 1, [Enum.KeyCode.Two] = 2, [Enum.KeyCode.Three] = 3, [Enum.KeyCode.Four] = 4, [Enum.KeyCode.Five] = 5 }
on(UIS.InputBegan, function(input)
	local k, box = input.KeyCode, UIS:GetFocusedTextBox()
	if box then
		if input.UserInputType == Enum.UserInputType.MouseButton1 and box:IsDescendantOf(gui) then passClick(box, gui) end
		return
	end
	if input.UserInputType == Enum.UserInputType.Keyboard and act.heard(k) then return end
	if k == act.code("menukey") then shut(not isShut)
	elseif k == act.code("wheelkey") then openWheel(true)
	elseif spin and NUM[k] and S.slots[NUM[k]] then point(NUM[k]) closeWheel(true)
	elseif k == Enum.KeyCode.K and (UIS:IsKeyDown(Enum.KeyCode.LeftMeta) or UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightMeta)) then shut(false) task.defer(function() search:CaptureFocus() end)
	elseif not Gui.MenuIsOpen then act.key(k) end
end)
on(Gui.MenuOpened, function() closeWheel(false) end)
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
if not pcall(function() gui.Parent = gethui() end) and not pcall(function() gui.Parent = game:GetService("CoreGui") end) then gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") end
frost.Parent = game:GetService("Lighting")
if genv.ZekoAuto then shut(true, true) else play(true) end
