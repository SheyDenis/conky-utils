-- tests/utils.lua
-- Shared helpers for Lua unit tests in this repository.

local M = {}

function M.assert_eq(actual, expected, msg)
    if actual ~= expected then
        error((msg or "assert_eq failed") .. string.format(": expected %q, got %q", expected, actual), 2)
    end
end

function M.assert_table_eq(actual, expected, msg)
    if #actual ~= #expected then
        error((msg or "assert_table_eq failed") .. string.format(": expected len %d, got %d", #expected, #actual), 2)
    end
    for i = 1, #expected do
        if actual[i] ~= expected[i] then
            error((msg or "assert_table_eq failed") .. string.format(": at [%d] expected %q, got %q", i, expected[i], actual[i]), 2)
        end
    end
end

return M
