local helpers = require("personal.luasnip-helper-funcs")

local function greek(trig, expansion)
  return helpers.autosnippet_after_non_alnum(trig, expansion, {
    t(expansion),
  })
end

return {
  greek(";a", [[\alpha]]),
  greek(";b", [[\beta]]),
  greek(";g", [[\gamma]]),
  greek(";G", [[\Gamma]]),
  greek(";d", [[\delta]]),
  greek(";D", [[\Delta]]),
  greek(";e", [[\eps]]),
  greek(";z", [[\zeta]]),
  greek(";h", [[\eta]]),
  greek(";o", [[\theta]]),
  greek(";O", [[\Theta]]),
  greek(";k", [[\kappa]]),
  greek(";l", [[\lambda]]),
  greek(";L", [[\Lambda]]),
  greek(";m", [[\mu]]),
  greek(";n", [[\nu]]),
  greek(";N", [[\nabla]]),
  greek(";x", [[\xi]]),
  greek(";X", [[\Xi]]),
  greek(";i", [[\pi]]),
  greek(";I", [[\Pi]]),
  greek(";r", [[\rho]]),
  greek(";s", [[\sigma]]),
  greek(";t", [[\tau]]),
  greek(";f", [[\phi]]),
  greek(";vf", [[\varphi]]),
  greek(";F", [[\Phi]]),
  greek(";c", [[\chi]]),
  greek(";p", [[\psi]]),
  greek(";P", [[\Psi]]),
  greek(";w", [[\omega]]),
  greek(";W", [[\Omega]]),
}
