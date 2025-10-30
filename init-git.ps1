<#
init-git.ps1
PowerShell helper to initialize a git repo locally and optionally push to a remote.

Usage:
  ./init-git.ps1 -RemoteUrl "https://github.com/you/repo.git"

This script will check for git, set local user config if provided via parameters,
run git init (if needed), add all files and commit. If -RemoteUrl is given it will
add the remote and attempt to push to the 'main' branch.
#>

param(
    [string]$RemoteUrl = $null,
    <#
    init-git.ps1
    PowerShell helper to initialize a git repo locally and optionally push to a remote.

    Usage:
      ./init-git.ps1 -RemoteUrl "https://github.com/you/repo.git"

    This script will check for git, set local user config if provided via parameters,
    run git init (if needed), add all files and commit. If -RemoteUrl is given it will
    add the remote and attempt to push to the 'main' branch.
    #>

    param(
        [string]$RemoteUrl = $null,
        [string]$UserName = $null,
        [string]$UserEmail = $null
    )

    function Check-Git {
        try {
            git --version 2>$null
            return $true
        } catch {
            return $false
        }
    }

    if (-not (Check-Git)) {
        Write-Host "git が見つかりません。先に Git for Windows をインストールしてください: https://git-scm.com/download/win" -ForegroundColor Yellow
        <#
        init-git.ps1
        PowerShell helper to initialize a git repo locally and optionally push to a remote.

        Usage:
          ./init-git.ps1 -RemoteUrl "https://github.com/you/repo.git"

        This script will check for git, set local user config if provided via parameters,
        run git init (if needed), add all files and commit. If -RemoteUrl is given it will
        add the remote and attempt to push to the 'main' branch.
        #>

        param(
            [string]$RemoteUrl = $null,
            [string]$UserName = $null,
            [string]$UserEmail = $null
        )

        function Check-Git {
            try {
                git --version 2>$null
                return $true
            } catch {
                return $false
            }
        }

        if (-not (Check-Git)) {
            Write-Host "git が見つかりません。先に Git for Windows をインストールしてください: https://git-scm.com/download/win" -ForegroundColor Yellow
            exit 1
        }

        if ($UserName) {
            git config user.name "$UserName"
        }
        if ($UserEmail) {
            git config user.email "$UserEmail"
        }

        if (-not (Test-Path .git)) {
            Write-Host "git init を実行しています..."
            git init
        } else {
            Write-Host ".git が既に存在します。初期化はスキップします。"
        }

        git add .
        git commit -m "Initial commit" --allow-empty -q

        if ($RemoteUrl) {
            try {
                git remote add origin $RemoteUrl
            } catch {
                Write-Host "既に origin が設定されている可能性があります。origin を上書きするには手動で実行してください。" -ForegroundColor Yellow
            }
            git branch -M main
            Write-Host "origin に push します..."
            git push -u origin main
        }

        Write-Host "完了。" -ForegroundColor Green
