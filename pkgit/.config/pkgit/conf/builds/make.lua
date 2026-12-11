return {
    targets = {
	default = {
	    build = function ()
		return os.execute("make -j $(nproc)")
	    end,
	    install = function ()
		return os.execute("PREFIX="..prefix.." make install")
	    end,
	    uninstall = function ()
		return os.execute("PREFIX="..prefix.." make uninstall")
	    end,
	},
	quiet = {
	    build = function ()
		return os.execute("make -j $(nproc) &>/tmp/pkgit_build.log")
	    end,
	    install = function ()
		return os.execute("PREFIX="..prefix.." make install &>/tmp/pkgit_build.log")
	    end,
	    uninstall = function ()
		return os.execute("PREFIX="..prefix.." make uninstall &>/tmp/pkgit_build.log")
	    end,
	},
    }
}
