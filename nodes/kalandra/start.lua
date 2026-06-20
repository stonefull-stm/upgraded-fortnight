local Node = require("classes.node")
local Choice = require("classes.choice")

local node = Node:new({
	id = "kalandra.start",
	--title = "Praia de Kalandra",
	description = "As ondas dançam, a brisa voa, enquanto o Sol te acolhe com um calor agradável, este lugar é tão belo quanto dizem as lendas. Mas para sua surpresa não tem mais ninguém aqui. Sua intuição diz que algo está errado.",
	header = [[
_\/_                 |                _\/_
/o\\             \       /            //o\
 |                 .---.                |
_|_______     --  /     \  --     ______|__
         `~^~^~^~^~^~^~^~^~^~^~^~`
]],
})

return node
