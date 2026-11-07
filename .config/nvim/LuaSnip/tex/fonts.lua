local helpers = require("personal.luasnip-helper-funcs")
local get_visual = helpers.get_visual
local in_mathzone = helpers.in_mathzone

local function math_font(trig, desc, expansion)
  return helpers.snippet_after_non_alnum(trig, {
    desc = desc,
    condition = in_mathzone,
    show_condition = in_mathzone,
  }, fmta(expansion, {
    d(1, get_visual),
  }))
end

return {
  s(
    {
      trig = "em",
      desc = [[Italics with \emph]],
    },
    fmta([[\emph{<>}]], {
      d(1, get_visual),
    })
  ),
  s(
    {
      trig = "bo",
      desc = [[Bold with \textbf]],
    },
    fmta([[\textbf{<>}]], {
      d(1, get_visual),
    })
  ),
  s(
    {
      trig = "tt",
      desc = [[Typewriter with \texttt]],
    },
    fmta([[\texttt{<>}]], {
      d(1, get_visual),
    })
  ),
  math_font("mt", "Upright text in math environments", [[\text{<>}]]),
  math_font("mr", "Upright math in math environments", [[\mathrm{<>}]]),
  math_font("mc", "Math calligraphy in math environments", [[\mathcal{<>}]]),
  math_font("mb", "Blackboard math in math environments", [[\mathbb{<>}]]),
  math_font("mf", "Boldface math in math environments", [[\mathbf{<>}]]),
}
