local GameData = require("classes.game_data")
local nodeLoader = require("node_loader")
local Engine = require("engine")

-- Habilita warnings
warn("@on")
--- Cria um singleton
local gameData = GameData:new()
_G.game = gameData

nodeLoader.loadNodes()
game.activeNode = nodeLoader.getInitialNode()

if nodeLoader.hasErrors() then
	print("Found errors... Aborting game!")
	os.exit()
end

local engine = Engine:new()
engine:runMainLoop()
