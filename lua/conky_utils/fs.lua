-- lua/conky_utils/fs.lua
-- Utilities for Conky filesystem widgets.

local str_utils = require("lua.conky_utils.string")

local M = {}

function M.conky_fs_utilization(...)
    local args = { ... }
    local res = {}

    local name_width = 13

    for i = 1, #args do
        local fs = tostring(args[i])

        -- Extract a readable name: last path element, but keep "/" as-is.
        local fs_name
        if fs == "/" then
            fs_name = "/"
        else
            local parts = str_utils.split(fs, "/")
            fs_name = parts[#parts] or fs
            if fs_name == "" then
                fs_name = fs
            end
        end

        fs_name = string.format("%-" .. tostring(name_width) .. "s", fs_name)

        table.insert(res, "${color grey} " .. fs_name .. "\t$color${fs_used " .. fs .. "}/${fs_size " .. fs .. "} ${fs_bar 6 " .. fs .. "}")
    end

    return table.concat(res, "\n")
end

return M
