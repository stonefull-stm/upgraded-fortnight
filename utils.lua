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
	local textToPrint = (textLength > 0) and "[" .. text:upper() .. "]" or "=="
	if textLength + charLength * 2 < n then
		return (chars .. textToPrint .. chars .. "=")
	else
		return (chars .. textToPrint .. chars)
	end
end

function utils.getOS()
	local separador = package.config:sub(1, 1)
	if separador == "\\" then
		return "Windows"
	else
		return "Unix (Linux / macOS)"
	end
end

function utils.clearScreen()
	if utils.getOS() == "Windows" then
		os.execute("cls")
	else
		os.execute("clear")
	end
end

function utils.getGameOverHeader()
	return [[
 ▄▄ •  ▄▄▄· • ▌ ▄ ·. ▄▄▄ .         ▌ ▐·▄▄▄ .▄▄▄  
▐█ ▀ ▪▐█ ▀█ ·██ ▐███▪▀▄.▀·   ▄█▀▄ ▪█·█▌▀▄.▀·▀▄ █·
▄█ ▀█▄▄█▀▀█ ▐█ ▌▐▌▐█·▐▀▀▪▄  ▐█▌.▐▌▐█▐█•▐▀▀▪▄▐▀▀▄ 
▐█▄▪▐█▐█▪ ▐▌██ ██▌▐█▌▐█▄▄▌  ▐█▌.▐▌ ███ ▐█▄▄▌▐█•█▌
·▀▀▀▀  ▀  ▀ ▀▀  █▪▀▀▀ ▀▀▀    ▀█▄▀▪. ▀   ▀▀▀ .▀  ▀
  ]]
end

return utils
