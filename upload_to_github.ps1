<#
PowerShell helper to initialize a git repo (if needed), commit changes and push to the
GitHub repository https://github.com/paquitagia/proyecto-web.git

USAGE (from project root):
  powershell -ExecutionPolicy Bypass -File .\upload_to_github.ps1
or, in an interactive PowerShell session:
  Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass; .\upload_to_github.ps1

Security note: this script will configure the remote and attempt to push. It does NOT
have any credentials baked in — you will be prompted by Git for credentials or must
have SSH/gh auth configured.
#>

param()

$ErrorActionPreference = 'Stop'
$repoUrl = 'https://github.com/paquitagia/proyecto-web.git'

Write-Host "Running upload_to_github.ps1 in: $(Get-Location)" -ForegroundColor Cyan

function ExecGit([string]$args) {
    $cmd = "git $args"
    Write-Host "-> $cmd" -ForegroundColor Yellow
    $proc = Start-Process -FilePath git -ArgumentList $args -NoNewWindow -PassThru -Wait -RedirectStandardOutput stdout.txt -RedirectStandardError stderr.txt
n    $out = Get-Content stdout.txt -Raw -ErrorAction SilentlyContinue
    $err = Get-Content stderr.txt -Raw -ErrorAction SilentlyContinue
    Remove-Item stdout.txt, stderr.txt -ErrorAction SilentlyContinue
    if ($proc.ExitCode -ne 0) {
        Write-Host "Git command failed: git $args" -ForegroundColor Red
        if ($err) { Write-Host $err -ForegroundColor Red }
        throw "git exit $($proc.ExitCode)"
    }
    return $out
}

try {
    # Check git availability
    if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
        Write-Host "Git is not installed or not in PATH. Please install Git before running this script." -ForegroundColor Red
        exit 1
    }

    # Are we inside a git repo?
    $inside = $false
    try {
        $inside = (git rev-parse --is-inside-work-tree 2>$null).Trim() -eq 'true'
    } catch {
        $inside = $false
    }

    if (-not $inside) {
        Write-Host "No git repo detected. Initializing a new git repository..." -ForegroundColor Green
        ExecGit 'init'
    } else {
        Write-Host "Git repository detected." -ForegroundColor Green
    }

    # Stage all changes
    ExecGit 'add --all'

    # Commit if there are changes
    $status = git status --porcelain
    if ([string]::IsNullOrWhiteSpace($status)) {
        Write-Host "No changes to commit." -ForegroundColor Yellow
    } else {
        $commitMessage = 'Initial commit: add project files and copilot instructions'
        ExecGit "commit -m \"$commitMessage\""
        Write-Host "Committed changes." -ForegroundColor Green
    }

    # Configure remote
    Write-Host "Configuring remote 'origin' to $repoUrl" -ForegroundColor Green
    try {
        ExecGit 'remote remove origin'
    } catch {
        # ignore if doesn't exist
    }
    ExecGit "remote add origin $repoUrl"

    # Ensure branch main and push
    ExecGit 'branch -M main'

    Write-Host "Pushing to remote origin/main (you may be prompted for credentials)..." -ForegroundColor Cyan
    ExecGit 'push -u origin main'

    Write-Host "Push completed. Verify the repository at: $repoUrl" -ForegroundColor Green
} catch {
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "If the push failed because the remote already has commits, fetch and rebase or resolve conflicts locally. See earlier guidance in the repo README or ask me for help." -ForegroundColor Yellow
    exit 2
}
