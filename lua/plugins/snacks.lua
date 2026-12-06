return {
  "folke/snacks.nvim",
  image = {
    enabled = true,
    -- Tells snacks to render images inline within files like markdown
    inline = true,
  }
  -- priority = 1000,
  -- lazy = false,
  -- opts = {
  --   image = {
  --     enabled = true,
  --     doc = {
  --       -- Only show the image when the cursor is on the directive
  --       only_render_image_at_cursor = true,
  --     },
  --     -- Hook into obsidian.nvim's path resolver
  --     -- resolve = function(path, src)
  --     --   local api = require("obsidian.api")
  --     --   if api.path_is_note(path) then
  --     --     return api.resolve_attachment_path(src)
  --     --   end
  --     -- end,
  --      resolve = function(path, src)
  --       local has_obsidian, api = pcall(require, "obsidian.api")
  --       if has_obsidian and api.path_is_note(path) then
  --         return api.resolve_attachment_path(src)
  --       end
  --       -- Fall back to standard parsing for non-vault markdown files
  --       return src
  --     end
  --   },
  -- }
}
