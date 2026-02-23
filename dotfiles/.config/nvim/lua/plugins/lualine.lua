return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    -- Get file owner (Unix only)
    local function file_owner()
      local file = vim.fn.expand("%:p")
      if file == "" then return "" end
      local ok, result = pcall(vim.fn.system, "stat -c '%U' " .. vim.fn.shellescape(file))
      if ok and result then
        return "  󰀉 " .. result:gsub("\n", "")
      end
      return ""
    end


    require("lualine").setup({
      options = {
        icons_enabled = true,
        theme = 'auto',
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
      },

      sections = {
        lualine_a = { { 'mode', separator = { left = '', right = '' }, right_padding = 2 } },
        lualine_b = {
          { 'branch' },
          { 'filename', path = 0, symbols = { modified = "●", readonly = "", unnamed = "[No Name]" } },
        },
        lualine_c = {},
        lualine_x = {},
        lualine_y = {
          { 'location', icon = "", fmt = function(str) return str:gsub(":", "/") end },
          { 'filetype' },
        },
        lualine_z = { { file_owner, separator = { left = ' ', right = '', left_padding = -2 } } },
      },

      inactive_sections = {
        lualine_a = { 'filename' },
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = { 'location' },
      },

      tabline = {},
      extensions = {},
    })

    -- Force background on blank sections
    -- Must come AFTER setup() so lualine doesn't overwrite them
    local blank_sections = {
      "lualine_c_normal",
      "lualine_x_normal",
      "lualine_b_inactive",
      "lualine_c_inactive",
      "lualine_x_inactive",
      "lualine_y_inactive",
    }

    local function apply_background()
      local normal_hl = vim.api.nvim_get_hl(0, { name = "Normal" })
      local bg = normal_hl.bg -- this is a number like 0x1d2021
      for _, hl in ipairs(blank_sections) do
        vim.api.nvim_set_hl(0, hl, { bg = bg, fg = bg })
      end
    end

    apply_background()

    -- Re-apply after any colorscheme change (lualine resets highlights on ColorScheme)
    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = apply_background,
    })
  end,
}
