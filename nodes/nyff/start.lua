local Node = require("classes.node")
local Choice = require("classes.choice")

local node = Node:new({
	id = "nyff.start",
	title = "Montanhas de Nyff",
	description = "Está frio, a neve está por todo o lugar, e o silêncio é ensurdecedor. Para melhorar a situação, você percebe que esqueceu sua mochila em casa, e a única comida que lhe resta é uma batata do dia anterior.",
	header = [[
	           /\
	          /**\
	         /****\   /\
	        /      \ /**\
	       /  /\    /    \        /\    /\  /\      /\            /\/\/\  /\
	      /  /  \  /      \      /  \/\/  \/  \  /\/  \/\  /\  /\/ / /  \/  \
	     /  /    \/ /\     \    /    \ \  /    \/ /   /  \/  \/  \  /    \   \
	    /  /      \/  \/\   \  /      \    /   /    \
	 __/__/_______/___/__\___\__________________________________________________
	 ]],
	choices = {
		Choice:new({
			destination = "nyff.congelou",
			description = "O frio é psicológico.",
		}),
	},
})

return node
