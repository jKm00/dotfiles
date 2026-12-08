-- Rebuild the Gradle project and reset kotlin_lsp so it picks up changes to
-- generated code (e.g. R.string.* after editing res/values/strings.xml).
-- Keymap: <leader>kr
local function refresh()
  local root = vim.fs.root(0, { 'gradlew', 'settings.gradle.kts', 'settings.gradle' })
  if not root then
    vim.notify('No Gradle project root found', vim.log.levels.ERROR)
    return
  end

  -- Stop kotlin_lsp so it releases its cache.
  for _, c in ipairs(vim.lsp.get_clients { name = 'kotlin_lsp' }) do
    c:stop(true)
  end

  vim.notify('Gradle assembleDebug...')
  vim.system({ './gradlew', 'assembleDebug' }, { cwd = root, text = true }, function(res)
    vim.schedule(function()
      -- Restart the server even when the build fails: it was stopped above,
      -- and a compile error in our own code shouldn't leave us without an
      -- LSP. Resource tasks (R.string.*) run before compileKotlin, so the
      -- generated code is usually fresh anyway.
      if res.code ~= 0 then
        vim.notify('Gradle build failed:\n' .. (res.stderr or ''):sub(-800), vim.log.levels.ERROR)
      end
      -- Drop the language server's cached workspace model.
      vim.fn.delete(vim.fn.expand '~/Library/Caches/JetBrains/IntelliJServer', 'rf')
      vim.cmd 'silent! bufdo if &ft == "kotlin" | edit | endif'
      vim.lsp.enable('kotlin_lsp', false)
      vim.defer_fn(function()
        vim.lsp.enable('kotlin_lsp', true)
        vim.notify('kotlin_lsp restarted')
      end, 300)
    end)
  end)
end

vim.api.nvim_create_user_command('KotlinRefresh', refresh, {})
vim.keymap.set('n', '<leader>kr', refresh, { desc = '[K]otlin [R]efresh (gradle + restart LSP)' })

return {}
