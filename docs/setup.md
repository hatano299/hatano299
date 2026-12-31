# 環境構築

新しい端末に、このリポジトリの設定を導入する手順。

## 前提

- [Homebrew](https://brew.sh/)が入っていること
- GitHubにSSHで接続できること
- コミットの署名に使うSSH鍵が、あらかじめあること

## 構成

トップレベルのフォルダのうち、`claude`・`zsh`・`git`・`karabiner`が`stow`のパッケージ。中身は、ホームからの相対パスを再現している。

| パッケージ | リンク先 |
|---|---|
| `claude` | `~/.claude/` |
| `zsh` | `~/.zshrc`・`~/.zprofile` |
| `git` | `~/.gitconfig`・`~/.config/git/` |
| `karabiner` | `~/.config/karabiner/` |

## 手順

### 1. このリポジトリをcloneする

```sh
git clone git@github.com:hatano299/hatano299.git ~/dev/apps/hatano299
cd ~/dev/apps/hatano299
```

### 2. パッケージを入れる

```sh
brew bundle
```

### 3. 端末固有の設定を作る

リポジトリには含めない。`~/.gitconfig.local`が無いと、コミットできない。

```ini
[user]
	name = <GitHubのユーザー名>
	email = <メールアドレス。noreplyアドレスを推奨>
	signingkey = <署名に使う公開鍵のパス>
[gpg "ssh"]
	allowedSignersFile = <allowed_signersのパス>
```

端末ごとのシェル設定を足したい場合は、`~/.zshrc.local`に書く。

### 4. リンクを貼る

先に、何が起きるかを確認する。衝突が出なければ、続けて貼る。

```sh
stow -n -v --no-folding claude zsh git
stow -n -v karabiner
stow --no-folding claude zsh git
stow karabiner
```

リンク先のホームと、無視する`.DS_Store`は、リポジトリ直下の`.stowrc`で指定している。リポジトリのフォルダで実行すること。

`--no-folding`は、`~/.claude`のようにアプリが状態ファイルを書き込むフォルダを、フォルダごとのリンクにしないための指定。Karabinerだけは、アプリが設定ファイルを置き換えて保存するため、フォルダごとのリンクにする。

同じ名前の実ファイルがあると衝突し、`stow`は何も変更せずに止まる。衝突したファイルは、`mv ~/.zshrc ~/.zshrc.bak`のように退避してから、やり直す。

### 5. oh-my-zshと、`.zshrc`が使うテーマ・プラグインを入れる

`.zshrc`が読み込むため、無いとターミナルの起動時にエラーになる。この手順を終えるまでは、新しいターミナルを開くとエラーが出る。`git`と`web-search`は、oh-my-zshに同梱されている。

```sh
git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/.oh-my-zsh/custom/themes/powerlevel10k
git clone https://github.com/zsh-users/zsh-autosuggestions.git ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
```

oh-my-zshの公式インストーラーは使わない。既存の`.zshrc`を退避して、別のものに置き換えてしまうため。

## 確認

- 新しいターミナルを開き、エラーが出ないこと
- `git config user.email`が、設定した値になること
- `ls -l ~/.claude/CLAUDE.md`が、リポジトリ内のファイルへのリンクになっていること

`~/.p10k.zsh`は、まだこのリポジトリで管理していない。無い端末では、初回の起動時に、powerlevel10kの設定ウィザードが始まる。

## よく使う操作

- リポジトリにファイルを足したあと：`stow -R --no-folding <パッケージ名>`。`karabiner`だけは`--no-folding`を付けない
- リンクを外す：`stow -D <パッケージ名>`
- 何が起きるかを先に見る：`-n -v`を付ける
