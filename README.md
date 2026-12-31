# configurations

System-wide configurations for my development environment(e.g. VSCode, zsh, tmux, vimium, etc.) 

## vscode settings

Collection of vscode settings files to reuse the settings across PCs.

## Export

```
code --list-extensions > vscode_extension_list.txt
```

## Import

```
PowerShell -ExecutionPolicy RemoteSigned "install_extension.ps1" "vscode_extension_list.txt"
```

## Terminal settings (zsh, neovim, tmux)

Managed with Ansible for Ubuntu (including WSL). Run as a normal user:

```
./setup.sh
```

It is idempotent: edit the files below and run it again to apply changes. Existing config files that differ are backed up next to the original.

- Preview changes: `./setup.sh --check --diff` (installs Ansible itself if missing)
- Packages, git repositories and config file destinations: `ansible/vars.yml`
- Neovim plugins: `Plug` lines in `init.lua`

## Reference

- https://qiita.com/kent-u/items/0f6de3f7526a1ec7eb7e


