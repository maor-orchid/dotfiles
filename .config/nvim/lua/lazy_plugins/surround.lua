local function setup()
  local surround = require('nvim-surround.config')
  require('nvim-surround').setup({
    surrounds = {
      ['f'] = {
        add = function()
          local result = surround.get_input('Enter the function name: ')
          if result then
            return { { result .. '(' }, { ')' } }
          end
        end,
      },
    },
  })
end

return {
  {
    'kylechui/nvim-surround',
    config = setup,
    event = 'VeryLazy',
    keys = {
      { 'ys', nil, desc = 'surround', mode = { 'n', 'v' } },
      { 'cs', nil, desc = 'surround', mode = { 'n', 'v' } },
      { 'ds', nil, desc = 'surround', mode = { 'n', 'v' } },
      { 'S', nil, desc = 'Visual mode surround', mode = 'v' },
    },
  },
}
