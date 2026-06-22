local utils = require("utils")

local Node = {}
Node.__index = Node

function Node:new(o)
	o = o or {}
	setmetatable(o, self)
	-- Valores default
	o.id = o.id or utils.gerarId(8)
	o.title = o.title or ""
	o.description = o.description or "A unknown place."
	o.header = o.header or ("Você está em " .. o.title)
	o.choices = o.choices or {}
	o.gameOver = o.gameOver or false
	o.gameWon = o.gameWon or false

	return o
end

return Node
