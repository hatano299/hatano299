# セットアップ

新しい端末に、このリポジトリの設定を導入する手順。

## 構成

トップレベルのフォルダのうち、`claude`・`zsh`・`git`・`karabiner`が`stow`のパッケージ。中身は、ホームからの相対パスを再現している。

| パッケージ | リンク先 |
|---|---|
| `claude` | `~/.claude/` |
| `zsh` | `~/.zshrc`・`~/.zprofile` |
| `git` | `~/.gitconfig`・`~/.config/git/` |
| `karabiner` | `~/.config/karabiner/` |

## 手順

1. Homebrewを入れ、このリポジトリをcloneする

   ```sh
   git clone git@github.com:hatano299/hatano299.git ~/dev/apps/hatano299
   cd ~/dev/apps/hatano299
   ```

2. パッケージを入れる

   ```sh
   brew bundle
   ```

3. 端末固有の設定を作る。リポジトリには含めない

   `~/.gitconfig.local`が無いと、コミットできない。

   ```ini
   [user]
   	name = <GitHubのユーザー名>
   	email = <メールアドレス。noreplyアドレスを推奨>
   	signingkey = <署名に使う公開鍵のパス>
   [gpg "ssh"]
   	allowedSignersFile = <allowed_signersのパス>
   ```

   端末ごとのシェル設定を足したい場合は、`~/.zshrc.local`に書く。

4. リンクを貼る

   ```sh
   stow --no-folding claude zsh git
   stow karabiner
   ```

   リンク先のホームと、無視するファイル（`.DS_Store`）は、リポジトリ直下の`.stowrc`で指定している。リポジトリのフォルダで実行すること。

   `--no-folding`は、`~/.claude`のようにアプリが状態ファイルを書き込むフォルダを、フォルダごとのリンクにしないための指定。Karabinerだけは、アプリが設定ファイルを置き換えて保存するため、フォルダごとのリンクにする。

   同じ名前の実ファイルがあると、`stow`は止まる。退避してからやり直す。

## 確認

- 新しいターミナルを開き、エラーが出ないこと
- `git config user.email`が、設定した値になること
- `ls -l ~/.claude/CLAUDE.md`が、リポジトリ内のファイルへのリンクになっていること

## よく使う操作

- リポジトリにファイルを足したあと：`stow -R --no-folding <パッケージ名>`。`karabiner`だけは`--no-folding`を付けない
- リンクを外す：`stow -D <パッケージ名>`
- 何が起きるかを先に見る：`-n -v`を付ける
