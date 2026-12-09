# .dotfiles

My configs, used through symlinks from `~/.config`.

| Folder | Contents | Destination |
| --- | --- | --- |
| `ghostty/` | `config.ghostty` | `~/.config/ghostty/config.ghostty` |
| `nvim/` | Neovim (based on kickstart.nvim) | `~/.config/nvim` |
| `rex/` | Rex `init.lua` and `amber-lock.json` | `~/.config/rex/` |
| `zsh/` | `zshrc`, `zprofile`, `p10k.zsh` | `~/.zshrc`, `~/.zprofile`, `~/.p10k.zsh` |

## Setup on a new machine

```sh
git clone https://github.com/LucaArgentieri/.dotfiles.git ~/Desktop/Projects/.dotfiles
cd ~/Desktop/Projects/.dotfiles
mkdir -p ~/.config/ghostty ~/.config/rex

ln -s "$PWD/ghostty/config.ghostty" ~/.config/ghostty/config.ghostty
ln -s "$PWD/nvim" ~/.config/nvim
ln -s "$PWD/rex/init.lua" ~/.config/rex/init.lua
ln -s "$PWD/rex/amber-lock.json" ~/.config/rex/amber-lock.json

ln -s "$PWD/zsh/zshrc" ~/.zshrc
ln -s "$PWD/zsh/zprofile" ~/.zprofile
ln -s "$PWD/zsh/p10k.zsh" ~/.p10k.zsh
```

`ln -s` does not overwrite: if a file or folder already exists at the destination, move it away first.

## Rex and Amber

Rex plugins are managed by [Amber](https://github.com/rawnly/amber) and declared in `rex/init.lua`. The installed plugins folder is not in the repo; it is generated.

1. Install the `amber` binary with [mise](https://mise.jdx.dev): `mise use -g github:rawnly/amber`
2. Clone the Lua library that `init.lua` loads, at the same version as the binary (check with `amber --version`):
   ```sh
   git clone --branch v0.2.2 https://github.com/rawnly/amber.git ~/.local/share/rex/amber
   ```
3. Install the plugins and reload the config:
   ```sh
   amber install
   rex config reload
   ```

`amber-lock.json` pins the plugin commits, so every machine gets the same versions. To upgrade them, run `amber update` and commit the lockfile.

Check with `amber doctor`. If it says Amber is not loaded, run `rex config reload`.

## Neovim

On first launch `nvim` installs its plugins by itself. `nvim/nvim-pack-lock.json` is tracked so every machine gets the same versions.

## Zsh

`zshrc` expects these to be installed first, otherwise it prints errors:

- [Oh My Zsh](https://ohmyz.sh) and the [powerlevel10k](https://github.com/romkatv/powerlevel10k) theme (`~/.oh-my-zsh/custom/themes/powerlevel10k`)
- [mise](https://mise.jdx.dev) at `~/.local/bin/mise`
- Homebrew at `/opt/homebrew` (`zprofile` also adds MacPorts, which is harmless if missing)

## Editing configs

Edit the files under `~/.config` as usual: they are symlinks, so you are editing the files in this repo. Then `git add`, `commit` and `push`.
