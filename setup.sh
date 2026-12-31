#!/usr/bin/env bash
# zsh / neovim / tmux 環境を構築する。何度実行しても同じ状態になる。
# 使い方: ./setup.sh [ansible-playbook のオプション]  例: ./setup.sh --check --diff
set -euo pipefail

if [ "$(id -u)" -eq 0 ]; then
  echo "root ではなく一般ユーザーで実行してください (必要な箇所だけ sudo を使います)" >&2
  exit 1
fi

cd "$(dirname "${BASH_SOURCE[0]}")/ansible"

if ! command -v ansible-playbook >/dev/null; then
  sudo apt-get update
  sudo apt-get install -y ansible-core
fi

# root が必要な処理とユーザー領域の処理を分けて実行する
sudo ansible-playbook -i localhost, -c local system.yml -e "target_user=$(id -un)" "$@"
ansible-playbook -i localhost, -c local user.yml "$@"

echo "完了しました。ターミナルを開き直すと zsh が起動します。"
