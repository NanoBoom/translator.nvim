local M = {}

---防抖函数，用于限制函数的执行频率
---@param func function 需要防抖的函数
---@param wait number 等待时间（毫秒）
---@param immediate boolean|nil 是否立即执行（true: 立即执行后防抖，false: 延迟执行）
---@return function 防抖后的函数
function M.debounce(func, wait, immediate)
	local timeout

	return function(...)
		local args = { ... }
		local later = function()
			timeout = nil
			if not immediate then
				func(unpack(args))
			end
		end

		local callNow = immediate and not timeout

		-- 清除之前的定时器
		if timeout then
			vim.fn.timer_stop(timeout)
		end

		-- 设置新的定时器
		timeout = vim.fn.timer_start(wait, later)

		-- 如果立即执行且没有等待中的定时器，则立即执行
		if callNow then
			func(unpack(args))
		end
	end
end

---节流函数，用于确保函数在指定时间内只执行一次
---@param func function 需要节流的函数
---@param wait number 等待时间（毫秒）
---@return function 节流后的函数
function M.throttle(func, wait)
	local timeout
	local lastCallTime = 0

	return function(...)
		local args = { ... }
		local now = vim.loop.now()

		if now - lastCallTime >= wait then
			lastCallTime = now
			func(unpack(args))
		else
			if timeout then
				vim.fn.timer_stop(timeout)
			end

			timeout = vim.fn.timer_start(wait - (now - lastCallTime), function()
				lastCallTime = vim.loop.now()
				func(unpack(args))
			end)
		end
	end
end

---深度合并表格
---@param target table 目标表格
---@param ... table 源表格
---@return table 合并后的表格
function M.deep_merge(target, ...)
	for i = 1, select("#", ...) do
		local source = select(i, ...)
		for k, v in pairs(source) do
			if type(v) == "table" and type(target[k]) == "table" then
				M.deep_merge(target[k], v)
			else
				target[k] = v
			end
		end
	end
	return target
end

---安全调用函数，避免错误
---@param func function 需要调用的函数
---@param ... any 函数参数
---@return any 函数执行结果，如果出错返回nil
function M.safe_call(func, ...)
	local success, result = pcall(func, ...)
	if not success then
		vim.notify("Error in safe_call: " .. tostring(result), vim.log.levels.ERROR)
		return nil
	end
	return result
end

return M
