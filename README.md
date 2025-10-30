# php-app

このリポジトリはローカル Apache (c:\Web\Apache24\htdocs) 上で動くシンプルな PHP フロントエンドです。

主なファイル
- `index.html` - フロントエンド（フォーム、アニメーションなど）
- `process.php` - フォーム送信を受けるサーバーサイド処理（PHP）
- `styles.css` - サイトのスタイル

素早く始める
1. 既にローカル Apache を使っているなら、ブラウザで `http://localhost/php-app/index.html` を開いてください。
2. GitHub にまとめたい場合は、付属の `init-git.ps1` スクリプトを使うと初期化から初回 push までの補助ができます（Git が必要）。

Docker や CI
- Docker 環境は本リポジトリ内ではまだ必須ではありません。必要なら私が `Dockerfile` / `docker-compose.yml` を作成します。
- 簡易的な GitHub Actions ワークフローを `.github/workflows/php.yml` に追加済み（PHP 8.3 を使う想定で簡単なチェックを行います）。

次の手順（推奨）
1. Git をインストール（Windows: Git for Windows を推奨）
2. PowerShell で以下を実行（または `init-git.ps1` を使う）:

```powershell
# Git がインストールされているか確認
git --version

# リポジトリ初期化（未実行の場合）
git init
git add .
git commit -m "Initial commit"

# GitHub リモートを作成して push
# (リモート URL は GitHub でリポジトリを作成して置き換える)
git remote add origin https://github.com/<あなたのユーザー名>/<リポジトリ名>.git
git branch -M main
git push -u origin main
```

詳しい手順は `GITHUB_PUSH_INSTRUCTIONS.md` を参照してください。

---
作業を続けたい場合は、どの手順を私が実行するか指示してください（ファイル作成のみ／端末での git 実行／GitHub リポジトリ作成の手順実行など）。
# PHP君アプリケーション

このプロジェクトは、ユーザーが命令を入力し、PHPがその命令に対する応答を生成するシンプルなウェブアプリケーションです。

## ファイル構成

- `index.html`: 
  - HTMLのエントリーポイントで、ユーザーが命令を入力するためのフォームを提供します。
  - フォームは`process.php`にPOSTリクエストを送信します。

- `process.php`: 
  - ユーザーから送信された命令を処理し、適切な応答を生成します。
  - 応答は`index.html`にリダイレクトされ、GETパラメータとして返されます。

## 使用方法

1. `index.html`をブラウザで開きます。
2. テキストボックスに命令を入力します。
3. 「送信」ボタンをクリックします。
4. PHP君からの返事が表示されます。

## 例

- 命令: "こんにちは" → 返事: "こんにちは！今日はどんなご用件ですか？"
- 命令: "天気は？" → 返事: "今日の天気は晴れです！"