---@type vim.lsp.Config
return {
  cmd = { "kustomize-ls" },
  filetypes = { "yaml" },
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local name = vim.fs.basename(fname)
    local root = vim.fs.root(bufnr, { ".git" })
    if name == "kustomization.yaml" or name == "kustomization.yml" or name == "Kustomization" then
      on_dir(root or vim.fs.dirname(fname))
    elseif root then
      on_dir(root) -- other YAML in a repo: references, hover, patch completion
    end
  end,
}
