-- init.lua で宣言されているが未インストールのプラグインを標準出力に列挙する
for name, spec in pairs(vim.g.plugs) do
  if vim.fn.isdirectory(spec.dir) == 0 then
    io.stdout:write('MISSING_PLUGIN ' .. name .. '\n')
  end
end
