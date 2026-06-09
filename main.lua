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

local engine = Engine:new()
engine:runMainLoop()
