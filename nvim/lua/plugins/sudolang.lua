-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

return {
  'alexrah/sudolang.nvim',
  ft = { 'sudolang' },
  dev = false,
  config = function()
    require('sudolang').setup()
  end,
}
