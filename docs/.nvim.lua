-- .nvim.lua
local project_jdk = "/usr/lib/jvm/java-17-openjdk-17.0.16.0.8-2.el8.x86_64" -- Change to your target JDK path

-- 1. Set JAVA_HOME for Neovim and any built-in terminals/processes
vim.fn.setenv("JAVA_HOME", project_jdk)

-- 2. Prepend the project JDK to the system PATH so 'java' and 'mvn' commands use it
local current_path = vim.fn.getenv("PATH")
vim.fn.setenv("PATH", project_jdk .. "/bin:" .. current_path)

-- Create an autocommand to modify jdtls configuration before it starts
vim.api.nvim_create_autocmd("FileType", {
    pattern = "java",
    callback = function()
        -- Safely require your global jdtls configuration module
        -- Replace 'user.lsp.jdtls' with the actual path to your jdtls setup file
        local status, jdtls_setup = pcall(require, "user.lsp.jdtls")
        if not status then return end

        -- Override the cmd or settings inside your configuration
        -- Example for overriding the runtime executable:
        if jdtls_setup.config and jdtls_setup.config.cmd then
            jdtls_setup.config.cmd[1] = project_jdk .. "/bin/java"
        end
        
        -- Example for overriding the java.configuration.runtimes setting:
        if jdtls_setup.config and jdtls_setup.config.settings then
            jdtls_setup.config.settings.java = {
                configuration = {
                    runtimes = {
                        {
                            name = "JavaSE-custom",
                            path = project_jdk,
                            default = true,
                        },
                    },
                },
            }
        end
    end,
})

