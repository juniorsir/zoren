-- Official Neovim Support & LSP Integration for Zoren (.zor, .zoren)
-- Place in ~/.config/nvim/lua/zoren.lua and require("zoren").setup()

local M = {}

function M.setup(opts)
  opts = opts or {}

  -- 1. Register .zor / .zoren filetypes
  vim.filetype.add({
    extension = {
      zor = "zoren",
      zoren = "zoren",
    },
  })

  -- 2. Configure Native Zoren Language Server (zoren lsp)
  local zoren_bin = opts.cmd or { "zoren", "lsp" }
  vim.api.nvim_create_autocmd("FileType", {
    pattern = "zoren",
    callback = function(args)
      vim.bo[args.buf].commentstring = "// %s"
      vim.bo[args.buf].shiftwidth = 4
      vim.bo[args.buf].tabstop = 4
      vim.bo[args.buf].expandtab = true

      if vim.lsp and vim.lsp.start then
        local root = vim.fs.root(args.buf, { "zoren.json", "manifest.zor", ".git" })
        vim.lsp.start({
          name = "zoren-lsp",
          cmd = zoren_bin,
          root_dir = root or vim.fn.getcwd(),
        })
      end
    end,
  })

  -- 3. Developer Workflow User Commands
  vim.api.nvim_create_user_command("ZorenRun", function()
    local file = vim.api.nvim_buf_get_name(0)
    vim.cmd("split | terminal zoren run " .. vim.fn.shellescape(file))
  end, { desc = "Compile and run current Zoren file" })

  vim.api.nvim_create_user_command("ZorenCheck", function()
    local file = vim.api.nvim_buf_get_name(0)
    vim.cmd("split | terminal zoren check " .. vim.fn.shellescape(file))
  end, { desc = "Run Zoren static linter & semantic checks" })

  vim.api.nvim_create_user_command("ZorenPluginList", function()
    vim.cmd("split | terminal zoren plugin list")
  end, { desc = "List all Zoren plugins and capabilities" })
end

return M
