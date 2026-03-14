-- tests/test_string_utils.lua
-- Minimal unit tests for lua/conky_utils/string.lua.
--
-- Run:
--   lua tests/test_string_utils.lua

local str_utils = require("lua.conky_utils.string")

local t = require("lua.tests.helpers.utils")
local assert_eq = t.assert_eq
local assert_table_eq = t.assert_table_eq

local tests = {}

function tests.test_nil_string_returns_empty()
    assert_table_eq(str_utils.split(nil, ","), {})
end

function tests.test_empty_string_returns_empty()
    assert_table_eq(str_utils.split("", ","), {})
end

function tests.test_nil_delim_returns_whole_string()
    assert_table_eq(str_utils.split("abc", nil), { "abc" })
end

function tests.test_empty_delim_splits_each_character()
    assert_table_eq(str_utils.split("abc", ""), { "a", "b", "c" })
end

function tests.test_simple_split()
    assert_table_eq(str_utils.split("a,b,c", ","), { "a", "b", "c" })
end

function tests.test_consecutive_delims_keep_empty_fields()
    assert_table_eq(str_utils.split("a,,c", ","), { "a", "", "c" })
end

function tests.test_leading_delim_keeps_empty_field()
    assert_table_eq(str_utils.split(",a", ","), { "", "a" })
end

function tests.test_trailing_delim_keeps_empty_field()
    assert_table_eq(str_utils.split("a,", ","), { "a", "" })
end

function tests.test_only_delim_produces_two_empty_fields()
    assert_table_eq(str_utils.split(",", ","), { "", "" })
end

function tests.test_multi_char_delim_plain_string()
    assert_table_eq(str_utils.split("a.*b.*c", ".*"), { "a", "b", "c" })
end

function tests.test_delim_not_found_returns_original_string()
    assert_table_eq(str_utils.split("abc", ","), { "abc" })
end

-- tiny runner
local passed, failed = 0, 0
for name, fn in pairs(tests) do
    local ok, err = pcall(fn)
    if ok then
        passed = passed + 1
    else
        failed = failed + 1
        io.stderr:write(string.format("FAIL %s: %s\n", name, err))
    end
end

io.write(string.format("Passed: %d, Failed: %d\n", passed, failed))
if failed > 0 then
    os.exit(1)
end
