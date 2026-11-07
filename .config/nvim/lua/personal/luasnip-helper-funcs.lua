local M = {}

local ls = require("luasnip")
local trig_engines = require("luasnip.nodes.util.trig_engines")
local sn = ls.snippet_node
local i = ls.insert_node

local function non_alnum_engine(trig, opts)
  return trig_engines.ecma("(?<![A-Za-z0-9])" .. trig, opts)
end

function M.snippet_after_non_alnum(trig, opts, nodes)
  return ls.snippet(vim.tbl_extend("force", {
    -- Completion labels and default snippet names use this literal trigger.
    trig = trig,
    trigEngine = non_alnum_engine,
    wordTrig = false,
  }, opts), nodes)
end

function M.autosnippet_after_non_alnum(trig, desc, nodes, condition)
  return M.snippet_after_non_alnum(trig, {
    snippetType = "autosnippet",
    desc = desc,
    condition = condition,
  }, nodes)
end

function M.get_visual(_, parent)
  if #parent.snippet.env.SELECT_RAW > 0 then
    return sn(nil, i(1, parent.snippet.env.SELECT_RAW))
  else
    return sn(nil, i(1))
  end
end

function M.in_mathzone()
  return vim.fn["vimtex#syntax#in_mathzone"]() == 1
end

function M.in_text()
  return vim.fn["vimtex#syntax#in_mathzone"]() == 0
end

return M
