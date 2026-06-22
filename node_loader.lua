local color = require("libs.color")
local nodeLoader = {}

---@class Choice
---@field destination string

---@class Node
---@field id string
---@field choices Choice[]

local nodeDictionary = {} ---@type table<string, Node>
local initialNode = nil ---@type Node
local hasErrors = false

local function loadNode(path)
	local success, nodeOrError = pcall(function()
		return require(path)
	end)
	if not success then
		warn(color.red("Falha ao carregar o node " .. path .. ". O node não existe."))
		hasErrors = true
		return
	end
	local node = nodeOrError ---@type Node
	if nodeDictionary[node.id] ~= nil then
		warn(color.red("Falha ao carregar o node " .. path .. ". O ID " .. node.id .. " já está registrado."))
		hasErrors = true
		return
	end
	nodeDictionary[node.id] = node
end

function nodeLoader.loadNodes()
	nodeDictionary = {}
	initialNode = require("nodes.start")
	nodeDictionary[initialNode.id] = initialNode
	loadNode("nodes.nyff.start")
	loadNode("nodes.nyff.congelou")
	loadNode("nodes.kalandra.start")

	-- Validate destinations
	for id, node in pairs(nodeDictionary) do
		_ = id
		for _, choice in pairs(node.choices) do
			local destinationId = choice.destination
			local destinationNode = nodeDictionary[destinationId]
			if destinationNode == nil then
				warn(color.red("Destino inválido: " .. destinationId .. " não encontrado no node " .. node.id))
				hasErrors = true
			end
		end
	end
end

---@return table<string, Node>
function nodeLoader.getNodes()
	return nodeDictionary
end

---@param nodeId string
---@return Node
function nodeLoader.getNode(nodeId)
	return nodeDictionary[nodeId]
end

---@return Node
function nodeLoader.getInitialNode()
	return initialNode
end

function nodeLoader.hasErrors()
	return hasErrors
end

return nodeLoader
