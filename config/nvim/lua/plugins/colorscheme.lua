return {
  'Mofiqul/dracula.nvim',
  name = 'dracula',
  priority = 1000,
  config = function()
    require('dracula').setup({
      transparent_bg = true,
      colors = {
        bg = '#000000',
        black = '#000000',
        menu = '#121218',
      },
    })

    vim.cmd('colorscheme dracula')
  end
}
