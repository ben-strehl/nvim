vim.pack.add({
  'https://github.com/mfussenegger/nvim-dap',
  'https://github.com/rcarriga/nvim-dap-ui',
  'https://github.com/nvim-neotest/nvim-nio' -- Required for UI
})

local dap = require('dap')

dap.adapters.lldb = {
  type = 'executable',
  command = '/Applications/Xcode.app/Contents/Developer/usr/bin/lldb-dap',
  name = 'lldb'
}

dap.adapters.cppdbg = {
  id = 'cppdbg',
  type = 'executable',
  command =
  '/Users/benjaminstrehl/.vscode/extensions/ms-vscode.cpptools-1.35.6-darwin-arm64/debugAdapters/bin/OpenDebugAD7',
}

vim.keymap.set("n", "<F5>", function() dap.continue() end)
vim.keymap.set("n", "<F10>", function() dap.step_over() end)
vim.keymap.set("n", "<F11>", function() dap.step_into() end)
vim.keymap.set("n", "<F12>", function() dap.step_out() end)
vim.keymap.set("n", "<leader>b", function() dap.toggle_breakpoint() end)

local dapui = require('dapui')
dapui.setup()

dap.listeners.before.attach.dapui_config = function()
  dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
  dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
  dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
  dapui.close()
end
