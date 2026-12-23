return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  branch = 'main',
  build = ":TSUpdate",
  config = function(_, _)

    local parser_config = require('nvim-treesitter.parsers')
    parser_config.fsharp = {
      install_info = {
        path = '~/Github/tree-sitter-fsharp/queries',
      }
    }

    local required_grammers ={
        'bash',
        'c_sharp',
        'cpp',
        'clojure',
        'dockerfile',
        'fish',
        'gitignore',
        'make',
        'regex',
        'fsharp',
        'python',
    }

    require('nvim-treesitter').install(required_grammers):wait(300000)

    vim.api.nvim_create_autocmd('FileType', {
      pattern = required_grammers,
      callback = function() vim.treesitter.start() end,
    })

  end
}

