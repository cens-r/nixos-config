local module = {}

module.rebind = function (keys, ...)
  hl.unbind(keys)
  return hl.bind(keys, ...)
end

return module
