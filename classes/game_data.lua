local GameData = {}
GameData.__index = GameData

function GameData:new(o)
	o = o or {}
	setmetatable(o, self)
	o.activeNode = o.activeNode or nil
	o.isOver = false
	return o
end

return GameData
