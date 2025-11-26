local M = {}

M.get_test_cmd = function()
  return vim.tbl_flatten({
    "bundle",
    "exec",
    "ruby",
    "-Itest",
  })
end

M.transform_spec_path = function(path)
  return path
end

M.results_path = function()
  return require("neotest.async").fn.tempname()
end

-- When true, uses `ruby -e "while (f = ARGV.shift)..."` loader for directory runs.
-- Set to false when using `rails test` which interprets -e as --environment.
M.use_ruby_loader = true

return M
