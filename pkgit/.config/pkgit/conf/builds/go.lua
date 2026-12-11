return {
    targets = {
	default = {
	    build = function ()
		return os.execute("go build")
	    end,
	    install = function ()
		return os.execute("env GOBIN="..prefix.." go install")
	    end,
	    uninstall = function ()
		-- TODO: make an uninstall
		print("No uninstall lol")
		return 0
	    end,
	},
	quiet = {
	    build = function ()
		return os.execute("go build &>/tmp/pkgit_build.log")
	    end,
	    install = function ()
		return os.execute("env GOBIN="..prefix.." go install &>/tmp/pkgit_build.log")
	    end,
	    uninstall = function ()
		-- TODO: make an uninstall
		-- print("No uninstall lol")
		return 0
	    end,
	}
    }
}
