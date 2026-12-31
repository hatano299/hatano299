# 環境構築

新しい端末に、このリポジトリの設定を導入する手順。

## 前提

- [Homebrew](https://brew.sh/)が入っていること
- GitHubにSSHで接続できること
- コミットの署名に使うSSH鍵を、用意していること

## 構成

リポジトリ直下の、設定ファイルを入れたフォルダが、`stow`のパッケージ。中身は、ホームからの相対パスを再現している。たとえば、`zsh/.zshrc`は`~/.zshrc`にリンクされる。パッケージ名のフォルダは、リンク先のパスに含まれない。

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

リポジトリには含めない。`~/.gitconfig.local`がないと、コミットできない。

```ini
[user]
	name = <GitHubのユーザー名>
	email = <メールアドレス。noreplyアドレスを推奨>
	signingkey = <署名に使う公開鍵のパス>
[gpg "ssh"]
	allowedSignersFile = <allowed_signersのパス>
```

端末ごとのシェル設定は、`~/.zshrc.local`に書く。

### 4. リンクを貼る

最初の2行は、何も変更せずに、衝突の有無を確認する。衝突がなければ、続けて残りの2行を実行する。

```sh
stow -n -v --no-folding claude zsh git
stow -n -v karabiner
stow --no-folding claude zsh git
stow karabiner
```

リンク先のホームと無視する`.DS_Store`は、リポジトリ直下の`.stowrc`で指定している。`.stowrc`は、リポジトリ直下で実行したときだけ読まれる。

`--no-folding`は、`~/.claude`のようにアプリが状態ファイルを書き込むフォルダを、フォルダごとのリンクにしないための指定。Karabinerだけは、アプリが設定ファイルを置き換えて保存するため、フォルダごとのリンクにする。

同じ名前の実ファイルがあると、`stow`は何も変更せずに止まる。そのファイルを、`mv ~/.zshrc ~/.zshrc.bak`のように退避してから、やり直す。

### 5. oh-my-zshとテーマ・プラグインを入れる

`.zshrc`が読み込むため、ないとターミナルの起動時にエラーになる。`git`と`web-search`は、oh-my-zshに同梱されている。

```sh
git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/.oh-my-zsh/custom/themes/powerlevel10k
git clone https://github.com/zsh-users/zsh-autosuggestions.git ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
```

oh-my-zshの公式インストーラーは使わない。既存の`.zshrc`を退避し、置き換えるため。

`~/.p10k.zsh`は、まだこのリポジトリで管理していない。ない端末では、ターミナルの初回の起動時に、powerlevel10kの設定ウィザードが始まる。

## ファイルを追加したとき

パッケージにファイルを追加しても、リンクは自動では増えない。貼り直す。`karabiner`だけは、`--no-folding`を付けない。

```sh
stow -R --no-folding <パッケージ名>
```
