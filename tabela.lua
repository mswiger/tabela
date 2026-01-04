local tabela = {}

local function iter(t)
  if tabela.isArray(t) then
    return ipairs(t)
  else
    return pairs(t)
  end
end

function tabela.isArray(t)
  if type(t) == "table" and t[1] ~= nil then
    return true
  end
  return false
end

function tabela.merge(t1, t2)
  local output = {}

  for k, v in iter(t1) do
    output[k] = v
  end

  for k, v in iter(t2) do
    output[k] = v
  end

  return output
end

return tabela
