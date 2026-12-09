-- ================================
-- Debugger(DAP) 配置
--
-- DAP: Debug Adapter Protocol
--
-- nvim-dap 是 DAP 客户端,
-- 负责调试会话, 断点, 单步执行等
-- 本身不包含各种语言的调试器,
-- 需要针对不同语言进行针对性配置
-- ================================

return {
  {
    "mfussenegger/nvim-dap", -- DAP 客户端, 不包含语言调试器
    lazy = true,
    dependencies = {
      {
        "rcarriga/nvim-dap-ui", -- 调试界面
        dependencies = {
          "nvim-neotest/nvim-nio",
        },
        opts = {},
        keys = {
          {
            "<leader>du",
            function()
              require("dapui").toggle()
            end,
            desc = "Toggle Debugger Panel",
          },
          {
            "<leader>dh",
            function()
              require("dap.ui.widgets").hover()
            end,
            desc = "Debugger Hover",
          },
          {
            "<leader>de",
            function()
              vim.ui.input({ prompt = "Expression: " }, function(expr)
                if expr then
                  require("dapui").eval(expr, { enter = true })
                end
              end)
            end,
            desc = "Evaluate Input",
          },
          {
            "<leader>de",
            function()
              require("dapui").eval()
            end,
            mode = "v",
            desc = "Evaluate Input",
          },
        },
      },
      {
        "theHamsta/nvim-dap-virtual-text", -- 在代码编辑区域内联显示变量值
        opts = {},
      },
    },
    keys = {
      {
        "<leader>da",
        function()
          require("dap").set_breakpoint()
        end,
        desc = "Add Breakpoint",
      },
      {
        "<leader>db",
        function()
          require("dap").toggle_breakpoint()
        end,
        desc = "Toggle Breakpoint",
      },
      -- {
      -- 	"<leader>dl",
      -- 	function()
      -- 		require("dap").list_breakpoints()
      -- 	end,
      -- 	desc = "List Breakpoints",
      -- },
      {
        "<leader>dx",
        function()
          require("dap").clear_breakpoints()
        end,
        desc = "Clear Breakpoints",
      },
      {
        "<leader>dc",
        function()
          require("dap").continue()
        end,
        desc = "Start/Continue",
      },
      {
        "<leader>di",
        function()
          require("dap").step_into()
        end,
        desc = "Step Into",
      },
      {
        "<leader>do",
        function()
          require("dap").step_over()
        end,
        desc = "Step Over",
      },
      {
        "<leader>dO",
        function()
          require("dap").step_out()
        end,
        desc = "Step Out",
      },
      {
        "<leader>dp",
        function()
          require("dap").pause()
        end,
        desc = "Pause",
      },
      {
        "<leader>dq",
        function()
          require("dap").close()
        end,
        desc = "Close Session",
      },
      {
        "<leader>dQ",
        function()
          require("dap").terminate()
        end,
        desc = "Terminate Session",
      },
      {
        "<leader>dr",
        function()
          require("dap").restart_frame()
        end,
        desc = "Restart",
      },
      {
        "<leader>dR",
        function()
          require("dap").repl.toggle()
        end,
        desc = "Toggle REPL(Read-Eval-Print Loop)",
      },
    },
    config = function(_, opts)
      local dap = require("dap")
      local dapui = require("dapui")

      vim.api.nvim_set_hl(0, "DapBreakpoint", {
        fg = "#f38ba8",
      })
      vim.api.nvim_set_hl(0, "DapBreakpointLine", {
        bg = "#313244",
      })

      vim.api.nvim_set_hl(0, "DapBreakpointCondition", {
        fg = "#f9e2af",
      })

      vim.api.nvim_set_hl(0, "DapLogPoint", {
        fg = "#89b4fa",
      })

      vim.api.nvim_set_hl(0, "DapStopped", {
        fg = "#a6e3a1",
      })

      vim.api.nvim_set_hl(0, "DapBreakpointRejected", {
        fg = "#6c7086",
      })

      local sign_icons = {
        DapBreakpoint = { text = "●", texthl = "DapBreakpoint", linehl = "DapBreakpointLine" }, -- 普通断点
        DapBreakpointCondition = { text = "◆", texthl = "DapBreakpointCondition" }, -- 条件断点
        DapLogPoint = { text = "■", texthl = "DapLogPoint" }, -- 日志断点
        DapStopped = { text = "→", texthl = "DapStopped" }, -- 当前暂停位置
        DapBreakpointRejected = { text = "○", texthl = "DapBreakpointRejected" }, -- 被调试适配器拒绝的断点
      }

      for name, config in pairs(sign_icons) do
        vim.fn.sign_define(name, config)
      end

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
    end,
  },
}
