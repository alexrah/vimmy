-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

local is_linux = require("utils").is_linux()
local autosave_group = vim.api.nvim_create_augroup('autosave', {})
-- started logic is required to avoid the "Autosave enabled" notification to show up every time loading nvim
local started = false

vim.api.nvim_create_autocmd('User', {
    pattern = 'AutoSaveEnable',
    group = autosave_group,
    callback = function(opts)
      if not started then return end
      vim.notify('AutoSave enabled', vim.log.levels.INFO)
    end,
})

vim.api.nvim_create_autocmd('User', {
    pattern = 'AutoSaveDisable',
    group = autosave_group,
    callback = function()
      vim.notify('AutoSave disabled', vim.log.levels.INFO)
    end,
})

---@type LazySpec[]
return {
  "okuuva/auto-save.nvim",
  dev = false,
  event = "VeryLazy",
  opts = {
    enabled = not is_linux,
  },
  config = is_linux and function(_, opts)
    local autosave = require "auto-save"
    autosave.setup(opts)
    started = true

    require("snacks.toggle")
      .new({
        name = "Auto Save",
        get = function() return autosave.enabled() end,
        set = function(state)
          if state then
            autosave.on()
          else
            autosave.off()
          end
        end,
      })
      :map "<leader>uW"
  end or function(_, opts)
    require("auto-save").setup(opts)
    started = true
  end,
  keys = not is_linux and {
    { "<leader>uW", "<cmd>ASToggle<CR>", desc = "Toggle auto-save" },
  } or nil,
}
