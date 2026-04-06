expose("tabela API", function ()
  _G.tabela = require("tabela")

  it("can be imported", function ()
    assert.are.equal(type(tabela), "table")
    assert.are.equal(type(tabela.dig), "function")
    assert.are.equal(type(tabela.isArray), "function")
    assert.are.equal(type(tabela.merge), "function")
  end)
end)

describe("tabela.join", function ()
  it("joins all of the given tables together into a single table", function ()
    local t1 = { "pizza", "bagels" }
    local t2 = { "oranges" }
    local t3 = {}
    local t4 = { "popsicles", "oranges", "apples" }

    local expected = { "pizza", "bagels", "oranges", "popsicles", "oranges", "apples" }
    assert.are.same(expected, tabela.join(t1, t2, t3, t4))
  end)
end)

describe("tabela.dig", function ()
  local t = {
    top = {
      middle = {
        bottom = 5,
      },
    },
  }

  it("returns the value at given path in the nested table", function ()
    assert.are.equal(t.top, tabela.dig(t, "top"))
    assert.are.equal(t.top.middle, tabela.dig(t, "top", "middle"))
    assert.are.equal(t.top.middle.bottom, tabela.dig(t, "top", "middle", "bottom"))
  end)

  it("returns nil if the value at the given path cannot be reached", function ()
    assert.are.equal(nil, tabela.dig(t, "other"))
    assert.are.equal(nil, tabela.dig(t, "top", "middle", "bottom", "below"))
  end)

  it("returns given table if no path is provided", function ()
    assert.are.equal(t, tabela.dig(t))
  end)
end)

describe("tabela.isArray", function ()
  it("returns true for a valid array value", function ()
    local array = { "apples", "oranges", "bananas" }
    assert.is_true(tabela.isArray(array))
  end)

  it("returns true for tables with mixed keys", function ()
    local mixed = { x = 5, y = 2, "apples" }
    assert.is_true(tabela.isArray(mixed))
  end)

  it("returns false for tables with non-numeric keys", function ()
    local map = { x = 5, y = 2 }
    assert.is_false(tabela.isArray(map))
  end)
end)

describe("tabela.merge", function ()
  it("merges the given tables into a single table", function ()
    local t1 = { x = 1, y = 2 }
    local t2 = { x = 5 }
    local t3 = { x = 6, z = "pizza" }
    local expected = { x = 6, y = 2, z = "pizza" }
    assert.are.same(expected, tabela.merge(t1, t2, t3))
  end)
end)
