-- lua/conky_utils/string.lua
--
-- Small string utilities intended for use from Conky Lua scripts.

local M = {}

--- Split a string by a delimiter.
--
-- Notes / behavior:
--   * If `str` is nil or empty, returns {}.
--   * If `delim` is nil, returns {str}.
--   * If `delim` is empty (""), splits into every character.
--   * `delim` is treated as a plain string (not a Lua pattern).
--   * Keeps empty fields (e.g. "a,,b" -> {"a", "", "b"}).
--
-- @param str string
-- @param delim string
-- @return table parts
function M.split(str, delim)
    local res = {}

    if str == nil or str == "" then
        return res
    end

    if delim == nil then
        table.insert(res, str)
        return res
    end

    -- Empty delimiter: split into every UTF-8 *byte* (i.e., each Lua "character"
    -- for plain ASCII; for unicode you'd want a proper UTF-8 iterator).
    if delim == "" then
        for i = 1, #str do
            table.insert(res, string.sub(str, i, i))
        end
        return res
    end

    local start = 1
    while true do
        local i, j = string.find(str, delim, start, true) -- plain find
        if i == nil then
            table.insert(res, string.sub(str, start))
            break
        end

        -- Keep empty fields when delimiters are adjacent by allowing i == start.
        table.insert(res, string.sub(str, start, i - 1))
        start = j + 1

        -- If delimiter is at end, keep trailing empty field
        if start == #str + 1 then
            table.insert(res, "")
            break
        end
    end

    return res
end

return M
