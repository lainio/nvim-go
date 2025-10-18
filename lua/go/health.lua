local M = {}

local health = vim.health   -- built-in module since 0.10
local tools = require("go.config").tools

function M.check()
  health.start("nvim-go: checking Go tools")

  local ok, any_err = true, false

  if vim.fn.executable("go") == 1 then
    health.info("Go installed.")
  else
    health.error("Go is not installed.")
    any_err = true
  end

  for _, val in ipairs(tools) do
    if vim.fn.executable(val.name) == 1 then
      health.info("Tool installed: " .. val.name)
    else
      health.error("Missing tool: " .. val.name)
      any_err = true
    end
  end

  if not any_err then
    health.ok("No issues found")
  end
end

return M
