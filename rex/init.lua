-- Rex config migrated from Herdr and Ghostty: no key bindings to migrate.

local amber = dofile(os.getenv("HOME") .. "/.local/share/rex/amber/amber.lua")

amber.setup({
	plugins = {
		{
			"DeepanshuMishraa/leaf",
			main = "leaf",
			build = [[LEAF_VERSION=$(awk -F'"' '/^version/ {print $2; exit}' Cargo.toml) sh site/public/install.sh]],
		},
	},
})
