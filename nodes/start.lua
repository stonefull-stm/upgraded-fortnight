local Node = require("classes.node")
local Choice = require("classes.choice")

local node = Node:new({
	id = "start",
	title = "Uma nova aventura",
	description = [[
  Em uma bela manhã ensolarada você acorda 
  e se prepara para embarcar em uma nova aventura, 
  mas uma importante decisão deve ser toamada. 
  Para onde você vai?
  ]],
	header = [[
    _      _             _                
   /_\  __| |_ _____ _ _| |_ _  _ _ _ ___ 
  / _ \/ _` \ V / -_) ' \  _| || | '_/ -_)
 /_/_\_\__,_|\_/\___|_||_\__|\_,_|_| \___|
  / __(_)_ __ _  _| |__ _| |_ ___ _ _     
  \__ \ | '  \ || | / _` |  _/ _ \ '_|    
  |___/_|_|_|_\_,_|_\__,_|\__\___/_|      
                                          
  ]],
	choices = {
		Choice:new({
			destination = "kalandra.start",
			description = "Para a praia ensolarada de kalandra",
		}),
		Choice:new({
			destination = "nyff.start",
			description = "Para as montanhas geladas de Nyff",
			condition = function()
				return game.banana
			end,
		}),
	},
})

return node
