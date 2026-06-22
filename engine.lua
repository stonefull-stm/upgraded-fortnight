local utils = require("utils")
local color = require("libs.color")
local nodeLoader = require("node_loader")
local Engine = {}
Engine.__index = Engine

function Engine:new()
	setmetatable({}, self)
	return self
end

function Engine:runMainLoop()
	-- local node = game.activeNode
	while not game.isOver do
		-- Pega node ativo
		local node = game.activeNode
		utils.clearScreen()
		-- Exibe node e suas choices
		self:printNode(node)

		-- Processar fim do jogo
		if node.gameOver then
			print()
			print(color.red("===== Game over ====="))
			print()
			os.exit()
		elseif node.gameWon then
			print()
			print(color.blue("===== Você venceu o jogo! ====="))
			print()
			os.exit()
		end
		local validChoices = self:getValidChoices(node)
		if #validChoices == 0 then
			warn(color.yellow("Nenhuma escolha válida para o node " .. node.id))
			os.exit()
		end
		-- Exibe opções de destino e aguarda resposta
		self:showChoices(validChoices)
		local choiceIndex = self:askForInput(#validChoices)
		local choice = validChoices[choiceIndex]
		-- Executar rotina da escolha
		choice:runRoutine()
		-- Avançar para o destino selecionado
		local destinantionId = choice.destination
		local destinationNode = nodeLoader.getNode(destinantionId)
		game.activeNode = destinationNode

		-- Encerra o jogo
		-- game.isOver = true
	end
end

function Engine:printNode(node)
	if node.header then
		print(color.red(string.rep("=", 50)))
		print(node.header)
	elseif node.gameOver then
		print(utils.getGameOverHeader())
	end
	print(color.paint(utils.centeredString(node.title, 50), color.codes.black, color.codes.bg_white))
	print(node.description)
	print(color.red(string.rep("=", 50)))
end

function Engine:getValidChoices(node)
	local result = {}
	for _, choice in pairs(node.choices) do
		if (not choice:hasCondition()) or (choice:hasCondition() and choice:runCondition()) then
			table.insert(result, choice)
		end
	end
	return result
end

function Engine:showChoices(choices)
	for i, choice in pairs(choices) do
		print(string.format("%d) %s", i, choice.description))
	end
end

function Engine:askForInput(amount)
	while true do
		io.write("> ")
		local answerString = io.read()
		local answer = tonumber(answerString)
		local isAnswerValid = answer ~= nil and answer >= 1 and answer <= amount
		if isAnswerValid then
			return answer
		end
		print(color.red(" Resposta inválida. Tente novamente."))
	end
end

return Engine
