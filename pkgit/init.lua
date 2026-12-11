---@type string?
local home = os.getenv("HOME")

---@type string
privilege_escalator = "/bin/sudo"
---@type string
prefix = home .. "/.local"
---@type table
install_directories = {
    bin = prefix.."/bin",
    include = prefix.."/include",
    lib = prefix.."/lib",
    src = prefix.."/share/pkgit",
}

function on_update()
    return os.execute("ls")
end

---@type table
repositories = require("conf.repos.init")
---@type table
build_systems = require("conf.builds.init")
