# GitHub へまとめる（手順）

以下は手順の抜粋です。ローカルで Git が入っていない場合は先にインストールしてください（Windows: Git for Windows を推奨）。

1. Git のインストール確認（PowerShell）

```powershell
git --version
```

2. ローカルリポジトリを初期化（`init-git.ps1` を使うと便利）

```powershell
# オプションでユーザー情報やリモート URL を渡せます
.\init-git.ps1 -UserName "あなたの名前" -UserEmail "you@example.com" -RemoteUrl "https://github.com/yourname/yourrepo.git"
```

3. GitHub のリポジトリを作成
- Web ブラウザで https://github.com にログイン → New repository → 名前を入力 → Create repository

4. リモートが未設定の場合は以下を実行

```powershell
git remote add origin https://github.com/<あなたのユーザー名>/<リポジトリ名>.git
git branch -M main
git push -u origin main
```

5. 既に origin がある場合は上書き前に確認

```powershell
git remote -v
git remote remove origin
git remote add origin https://github.com/<あなたのユーザー名>/<リポジトリ名>.git
```

注意
- GitHub に push するためには GitHub 側での認証（PAT か SSH キー）が必要です。HTTPS で push する場合は PAT（Personal Access Token）を使うことを推奨します。

PAT を使う場合の簡単な流れ:
1. GitHub > Settings > Developer settings > Personal access tokens でトークン作成（repo 権限）
2. push 時にパスワード欄に PAT を入力
