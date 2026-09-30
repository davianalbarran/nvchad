local jdtls = require "jdtls"
local nvchad = require "nvchad.configs.lspconfig"

local root = jdtls.setup.find_root {
  "mvnw",
  "gradlew",
  "settings.gradle",
  "settings.gradle.kts",
  ".git",
  "pom.xml",
  "build.gradle",
  "build.gradle.kts",
}

if not root then
  return
end

local workspace = vim.fn.stdpath "cache"
  .. "/jdtls/"
  .. vim.fn.sha256(root)

jdtls.start_or_attach {
  cmd = {
    vim.fn.stdpath "data" .. "/mason/bin/jdtls",
    "-data",
    workspace,
  },

  cmd_env = {
    JAVA_HOME = "/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home/",
  },

  root_dir = root,
  capabilities = nvchad.capabilities,

  on_attach = function(client, bufnr)
    nvchad.on_attach(client, bufnr)

    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, {
        buffer = bufnr,
        desc = desc
      })
    end

    map("<leader>jo", jdtls.organize_imports, "Java organize imports")
    map("<leader>jf", function()
      vim.lsp.buf.format { async = true }
    end, "Java format")
  end,
}
