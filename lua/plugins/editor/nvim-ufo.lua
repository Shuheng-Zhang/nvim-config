-- ================================
-- 代码折叠
-- ================================

return {
  {
    "kevinhwang91/nvim-ufo",
    dependencies = {
      "kevinhwang91/promise-async",
    },
    event = { "BufReadPost", "BufNewFile" },
    keys = {
      {
        "zR",
        function()
          require("ufo").openAllFolds()
        end,
        desc = "Open all folds",
      },
      {
        "zM",
        function()
          require("ufo").closeAllFolds()
        end,
        desc = "Close all folds",
      },
      {
        "zP",
        function()
          require("ufo.preview"):peekFoldedLinesUnderCursor()
        end,
        desc = "Preview folded lines",
      },
    },
    init = function()
      -- 全局折叠配置
      vim.o.foldcolumn = "1"
      vim.o.foldlevel = 99 -- Using ufo provider need a large value, feel free to decrease the value
      vim.o.foldlevelstart = 99
      vim.o.foldenable = true
      vim.o.fillchars = [[eob: ,fold: ,foldopen:,foldsep: ,foldclose:]]

      -- 自动命令对指定 Buffer 类型停用折叠
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "oil", "neo-tree", "Outline", "lazy" },
        callback = function()
          -- 模块 ufo 未加载时不执行
          if package.loaded["ufo"] then
            require("ufo").detach()
          end
          vim.opt_local.foldenable = false
        end,
      })
    end,
    config = function(_, opts)
      --- 自定义折叠行样式
      ---
      --- @param virtText table content block object
      --- @param lnum number start of folding line
      --- @param endLnum number end of folding line
      --- @param width number max usable display width
      --- @param truncate function content text truncate function
      local function custom_style_foldtext(virtText, lnum, endLnum, width, truncate)
        local newVirtText = {}
        local containerWidth = width - vim.fn.strdisplaywidth(suffix)

        local range_lines = endLnum - lnum + 1

        local suffix = nil

        -- 根据窗口宽度匹配标记
        --
        -- 窗口宽度 <= 80 时仅显示折叠范围(开始行到结束行)的行数量
        -- 窗口宽度 > 80 时将扩展显示行范围(开始行到结束行)
        if containerWidth <= 80 then
          suffix = string.rep(" ", 2) .. ("󰁂 %dL"):format(range_lines)
        else
          suffix = string.rep(" ", 2) .. ("󰁂 %d-%d · %dL"):format(lnum, endLnum + 1, range_lines)
        end

        -- used with counter
        local curWidth = 0

        for _, chunk in ipairs(virtText) do
          local chunkText = chunk[1]
          local chunkWidth = vim.fn.strdisplaywidth(chunkText)
          if containerWidth > curWidth + chunkWidth then
            table.insert(newVirtText, chunk)
          else
            chunkText = truncate(chunkText, containerWidth - curWidth)
            local hlGroup = chunk[2]
            table.insert(newVirtText, { chunkText, hlGroup })
            chunkWidth = vim.fn.strdisplaywidth(chunkText)

            if curWidth + chunkWidth < containerWidth then
              suffix = suffix .. (" "):rep(containerWidth - curWidth - chunkWidth)
            end
            break
          end
          curWidth = curWidth + chunkWidth
        end

        ------------ 自定义折叠行边框样式, 按需启用 ----------

        -- local suffix_arrow = ""
        -- table.insert(newVirtText, { suffix_arrow, "@comment.todo" })
        -- curWidth = curWidth + vim.fn.strdisplaywidth(suffix_arrow)

        -- local padding = ""
        -- if curWidth < continerWidth then
        -- 	padding = (" "):rep(continerWidth - curWidth - 2)
        -- end

        -- local resultSuffix = padding .. suffix

        ------------ 自定义折叠行边框样式, 按需启用 ----------

        table.insert(newVirtText, { suffix, "@character.special" })

        return newVirtText
      end

      --- 自定义 FoldingProvider: 优先尝试 LSP, 否则回退到 Treesitter
      ---
      --- nvim-ufo 只允许两个 Provider, 要实现 LSP -> Treesitter -> indent,
      --- 需要将 LSP 和 Treesitter 合并为一个, 以满足 nvim-ufo 的要求
      local function folding_provider_lsp_then_treesitter(bufnr)
        return require("async")(function()
          -- Level 1: 优先尝试 LSP 折叠
          local ok, ranges = pcall(await, require("ufo.provider.lsp").getFolds(bufnr))
          if not ok then
            ranges = nil
          end

          -- Level 2: 次级尝试 Treesitter 折叠
          if not ranges or #ranges == 0 then
            local ts = require("ufo.provider.treesitter")
            local ok, ts_ranges = pcall(ts.getFolds, bufnr)
            ranges = ok and ts_ranges or nil
          end

          -- Level 3: 回退至 selector 的第二 Provider, 即 indent
          if not ranges or #ranges == 0 then
            error("UfoFallbackException")
          end

          return ranges
        end)
      end

      opts.fold_virt_text_handler = custom_style_foldtext
      opts.provider_selector = function(buffnr, filetype, buffertype)
        -- Markdown 直接使用 Treesitter 折叠, 省略等待
        if filetype == "markdown" or filetype == "markdown.mdx" then
          return { "treesitter", "indent" }
        end

        return { folding_provider_lsp_then_treesitter, "indent" }
      end

      local ufo = require("ufo")
      ufo.setup(opts)

      local fold = require("ufo.fold")
      local folding_method = "textDocument/foldingRange"
      local pending_refresh = {}

      --- 统一的折叠刷新
      ---
      --- @param bufnr number Buffer ID
      local function request_fold_refresh(bufnr)
        if not vim.api.nvim_buf_is_loaded(bufnr) or not ufo.hasAttached(bufnr) then
          return false, "UFO is not attached to this buffer."
        end

        local fb = fold.get(bufnr)
        if not fb then
          return false, "UFO fold state is not initialized."
        end
        if fb.status == "stop" then
          return false, "UFO fold updates are paused. Run :UfoEnableFold to resume."
        end

        -- enableFold 会重新走 provider，并可能异步应用折叠
        ufo.enableFold(bufnr)
        return true
      end

      -- 自动命令, 在 LSP foldingRange 就绪后切换 provider
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp-attach-ufo", { clear = true }),
        desc = "Refresh UFO folds when a folding-capable LSP attaches",
        callback = function(ev)
          local bufnr = ev.buf
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          if not client or not client:supports_method(folding_method, bufnr) or pending_refresh[bufnr] then
            return
          end

          -- 同一轮事件循环内，同一个缓冲区只提交一次更新
          pending_refresh[bufnr] = true
          vim.schedule(function()
            pending_refresh[bufnr] = nil
            if not vim.api.nvim_buf_is_loaded(bufnr) then
              return
            end

            local ft = vim.bo[bufnr].filetype

            -- Markdown 类型使用 Tree-sitter 折叠,
            -- 无需触发基于 LSP 的折叠刷新
            if ft == "markdown" or ft == "markdown.mdx" then
              return
            end

            -- 在 LSP 启动后(挂载到Buffer后), 重新核对折叠能力, 处理客户端已退出的问题
            if #vim.lsp.get_clients({ bufnr = bufnr, method = folding_method }) > 0 then
              request_fold_refresh(bufnr)
            end
          end)
        end,
      })

      -- 用户命令, 手动重建折叠
      vim.api.nvim_create_user_command("RefreshFold", function()
        local ok, reason = request_fold_refresh(vim.api.nvim_get_current_buf())
        if not ok then
          vim.notify(reason, vim.log.levels.WARN)
          return
        end

        vim.notify("Fold refresh requested", vim.log.levels.INFO)
      end, { desc = "Request UFO fold refresh for the current buffer" })
    end,
  },
}
