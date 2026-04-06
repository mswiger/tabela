local tabela = {}

--- Joins all of the given "array" tables into a single table. Values will be added to the table in
--- the order that the tables are provided from left-to-right.
---
--- @vararg { [integer]: any } tables to be joined
--- @return { [integer]: any } # table representing joined tables
function tabela.join(...)
  local output = {}

  for _, t in ipairs({...}) do
    for _, v in ipairs(t) do
      table.insert(output, v)
    end
  end

  return output
end

--- Traverses a nested set of tables using the list of keys provided. If the value does not exist at
--- any point during the traversal, nil is returned. Else, the value at the provided path is returned.
---
--- @param t table top-level table from which to begin traversal
--- @vararg any
function tabela.dig(t, ...)
  local currentValue = t

  for _, key in ipairs({...}) do
    if type(currentValue) == "table" then
      currentValue = currentValue[key]
    else
      return nil
    end
  end

  return currentValue
end

--- Returns true if given table is array-like, where the definition of array-like is that it contains
--- a 1 index with a non-nil value.
--- @param t table table to check
--- @return boolean # true if table is array-like, false otherwise
function tabela.isArray(t)
  if type(t) == "table" and t[1] ~= nil then
    return true
  end
  return false
end

--- Merges all the given "hashmap" tables into a single table. Values are added to the table in
--- the order that the tables are provided from left-to-right, where successive tables will overwrite
--- existing keys from previous tables.
---
--- @vararg table tables to be merged
--- @return table # table representing merged tables
function tabela.merge(...)
  local output = {}

  for _, t in ipairs({...}) do
    for k, v in pairs(t) do
      output[k] = v
    end
  end

  return output
end

return tabela
