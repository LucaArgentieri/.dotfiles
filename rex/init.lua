-- Rex config migrated from Herdr and Ghostty: no key bindings to migrate.

local amber = dofile(os.getenv("HOME") .. "/.local/share/rex/amber/amber.lua")

amber.setup({
	plugins = {
		{
			"DeepanshuMishraa/leaf",
			main = "leaf",
			-- Rex opens panes with a minimal PATH, so point at the binary installed by the build step
			opts = { bin = { os.getenv("HOME") .. "/.local/bin/leaf" } },
			build = [[LEAF_VERSION=$(awk -F'"' '/^version/ {print $2; exit}' Cargo.toml) sh site/public/install.sh]],
		},
	},
})
