local color = {}

local ESC = "\27["

color.codes = {
	reset = ESC .. "0m",
	bold = ESC .. "1m",
	dim = ESC .. "2m",
	underline = ESC .. "4m",

	black = ESC .. "30m",
	red = ESC .. "31m",
	green = ESC .. "32m",
	yellow = ESC .. "33m",
	blue = ESC .. "34m",
	magenta = ESC .. "35m",
	cyan = ESC .. "36m",
	white = ESC .. "37m",

	bg_black = ESC .. "40m",
	bg_red = ESC .. "41m",
	bg_green = ESC .. "42m",
	bg_yellow = ESC .. "43m",
	bg_blue = ESC .. "44m",
	bg_magenta = ESC .. "45m",
	bg_cyan = ESC .. "46m",
	bg_white = ESC .. "47m",
}

function color.paint(text, ...)
	local styles = { ... }
	return table.concat(styles) .. tostring(text) .. color.codes.reset
end

function color.red(text)
	return color.paint(text, color.codes.red)
end

function color.green(text)
	return color.paint(text, color.codes.green)
end

function color.yellow(text)
	return color.paint(text, color.codes.yellow)
end

function color.blue(text)
	return color.paint(text, color.codes.blue)
end

function color.bold(text)
	return color.paint(text, color.codes.bold)
end

function color.success(text)
	return color.paint(text, color.codes.bold, color.codes.green)
end

function color.error(text)
	return color.paint(text, color.codes.bold, color.codes.red)
end

function color.warn(text)
	return color.paint(text, color.codes.bold, color.codes.yellow)
end

function color.info(text)
	return color.paint(text, color.codes.bold, color.codes.blue)
end

return color
