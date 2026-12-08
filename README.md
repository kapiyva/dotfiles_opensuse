This repository is made for openSUSE.

# セットアップ

github cli をインストール  
`https://github.com/cli/cli/blob/trunk/docs/install_linux.md`

`dotfiles`をクローン  
`gh repo clone kapiyva/dotfiles ~/dotfiles -- --recurse-submodules`

ブートストラップを実行（mise をインストールし、`mise bootstrap` を実行する）  
`~/dotfiles/bootstrap.sh`（デスクトップの場合は `~/dotfiles/bootstrap.sh --desktop`）

既存の `~/.bashrc` などがリンク先と衝突すると停止するので、中身を確認してから
`mise -C ~/dotfiles dot apply --force` で上書きするか、退避してから再実行する。

# 構成

すべて mise で宣言的に管理している。

| ファイル | 内容 |
| --- | --- |
| `config/mise/config.toml` | 共通ツール（`~/.config/mise` にリンク） |
| `config/mise/config.desktop.toml` | デスクトップ用ツール |
| `mise.toml` | 共通の zypper パッケージ・シンボリックリンク |
| `mise.desktop.toml` | デスクトップ用の zypper パッケージ・シンボリックリンク・xremap サービス |

デスクトップかどうかは `config/mise/miserc.local.toml`（git 管理外、`bootstrap.sh --desktop` が作成）の
`env = ["desktop"]` で切り替える。

設定を変更したら `mise -C ~/dotfiles bootstrap` で反映する（`--dry-run` で事前確認できる）。

---

# for Desktop

## フォント

`https://github.com/yuru7/udev-gothic/`
`https://fonts.google.com/specimen/IBM+Plex+Sans`

## ショートカット設定

`kde_shortcuts.kksrc`をインポート
