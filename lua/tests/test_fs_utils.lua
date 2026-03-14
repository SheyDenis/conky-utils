-- tests/test_fs_utils.lua
-- Minimal unit tests for lua/conky_utils/fs.lua.
--
-- Run:
--   lua tests/test_fs_utils.lua

local t = require("lua.tests.helpers.utils")
local assert_eq = t.assert_eq

local fs_utils = require("lua.conky_utils.fs")

local tests = {}

function tests.test_single_root_mount_formats_name_and_macros()
    local out = fs_utils.conky_fs_utilization("/")
    local expected = "${color grey} /            \t$color${fs_used /}/${fs_size /} ${fs_bar 6 /}"
    assert_eq(out, expected)
end

function tests.test_extracts_last_path_component_as_name()
    local out = fs_utils.conky_fs_utilization("/home")
    local expected = "${color grey} home         \t$color${fs_used /home}/${fs_size /home} ${fs_bar 6 /home}"
    assert_eq(out, expected)
end

function tests.test_multiple_mounts_join_with_newlines()
    local out = fs_utils.conky_fs_utilization("/", "/var/log")
    local expected = table.concat({
        "${color grey} /            \t$color${fs_used /}/${fs_size /} ${fs_bar 6 /}",
        "${color grey} log          \t$color${fs_used /var/log}/${fs_size /var/log} ${fs_bar 6 /var/log}",
    }, "\n")
    assert_eq(out, expected)
end

function tests.test_trailing_slash_uses_original_path_as_fallback_label()
    -- string_utils.split keeps empty last field for a trailing delimiter.
    -- conky_fs_utilization should fall back to the original path for display.
    local out = fs_utils.conky_fs_utilization("/mnt/")
    local expected = "${color grey} /mnt/        \t$color${fs_used /mnt/}/${fs_size /mnt/} ${fs_bar 6 /mnt/}"
    assert_eq(out, expected)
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
