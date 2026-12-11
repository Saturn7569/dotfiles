column_padding = 2

art = {
    source = "./logos/dragon.txt",
}

function fetch()
    return {
	columns = {
	    art.out,
	    {
		color.white(user.name .. "@" .. host.name),
		color.red("os:      ") .. string.lower("dacctal os (tm)"),
		color.yellow("kernel:  ") .. "linux " .. kernel.release,
		color.green("cpu:     ") .. string.lower(cpu.name),
		color.magenta("ram:     ") .. string.format("%.1fGB/%.1fGB (%.1f%%)", memory.used_gb, memory.total_gb, memory.percent),
	    }
	}
    }
end
