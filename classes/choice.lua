local Choice = {}
Choice.__index = Choice

function Choice:new(o)
	o = o or {}
	setmetatable(o, self)
	-- Valores default
	o.description = o.description or "A unknown choice."
	o.destination = o.destination or "Nowhere"
	o.condition = o.condition or nil
	o.routine = o.routine or nil
	return o
end

function Choice:hasCondition()
	return self.condition ~= nil
end

function Choice:runCondition()
	if self.condition ~= nil and type(self.condition) == "function" then
		return self.condition()
	end
	return true
end

function Choice:runRoutine()
	if self.routine ~= nil and type(self.routine) == "function" then
		self.routine()
	end
end

return Choice
