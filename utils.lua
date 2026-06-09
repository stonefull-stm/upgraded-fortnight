local utils = {}

math.randomseed(os.time())

function utils.gerarId(comprimento)
	local caracteres = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
	local id = ""

	for i = 1, (comprimento or 16) do
		_ = i
		local indiceAleatorio = math.random(1, #caracteres)
		id = id .. caracteres:sub(indiceAleatorio, indiceAleatorio)
	end

	return id
end

function utils.centeredString(text, n)
	local textLength = string.len(text)
	local charLength = math.floor((n - textLength) / 2)
	local chars = string.rep("=", charLength - 1)
	return (chars .. " " .. text .. " " .. chars)
end

return utils
