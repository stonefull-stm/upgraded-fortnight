local utils = require("utils")
local color = require("libs.color")
local Engine = {}
Engine.__index = Engine

function Engine:new()
	setmetatable({}, self)
	return self
end

function Engine:runMainLoop()
	local node = game.activeNode
	os.execute("clear")
	while not game.isOver do
		self:printNode(node)
		game.isOver = true
	end
end

function Engine:printNode(node)
	if node.header then
		print(color.red(string.rep("=", 50)))
		print(node.header)
	end
	print(color.paint(utils.centeredString(node.title, 50), color.codes.black, color.codes.bg_white))
	print(node.description)
	print(color.red(string.rep("=", 50)))
end

return Engine
