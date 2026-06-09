local utils = require("utils")

local Node = {}
Node.__index = Node

function Node:new(o)
	o = o or {}
	setmetatable(o, self)
	-- Valores default
	o.id = o.id or utils.gerarId(8)
	o.title = o.title or "Unknown Place"
	o.description = o.description or "A unknown place."
	o.header = o.header or ("You are at " .. o.title)
	o.choices = o.choices or {}

	return o
end

return Node
