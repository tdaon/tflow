#Requires -Version 5.1
$ErrorActionPreference = 'Stop'

$root = (Resolve-Path $PSScriptRoot).ProviderPath
$userHome = if ($env:HOME) { $env:HOME } else { $env:USERPROFILE }
$copilot = if ($env:COPILOT_HOME) { $env:COPILOT_HOME } else { Join-Path $userHome '.copilot' }
$claude = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $userHome '.claude' }
$codex = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $userHome '.codex' }

function Get-LinkTarget([string]$path) {
    $item = Get-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
    if (-not $item -or -not $item.LinkType) { return $null }
    $target = @($item.Target)[0]
    if (-not $target) { return $null }
    if (-not [System.IO.Path]::IsPathRooted($target)) {
        $target = Join-Path (Split-Path $path -Parent) $target
    }
    return [System.IO.Path]::GetFullPath($target).TrimEnd('\', '/')
}

function Link([string]$source, [string]$target, [string]$phase) {
    $source = [System.IO.Path]::GetFullPath($source).TrimEnd('\', '/')
    if ((Get-LinkTarget $target) -eq $source) { return }

    # Test-Path misses broken links, so ask Get-Item as well.
    if ((Test-Path -LiteralPath $target) -or (Get-Item -LiteralPath $target -Force -ErrorAction SilentlyContinue)) {
        [Console]::Error.WriteLine("Existing path: $target. Move it aside and rerun the installer.")
        exit 1
    }
    if ($phase -ne 'install') { return }

    New-Item -ItemType Directory -Force -Path (Split-Path $target -Parent) | Out-Null
    $isDirectory = Test-Path -LiteralPath $source -PathType Container
    try {
        New-Item -ItemType SymbolicLink -Path $target -Target $source | Out-Null
    } catch {
        # Windows PowerShell 5.1 New-Item ignores Developer Mode; mklink honors it.
        $kind = if ($isDirectory) { '/D ' } else { '' }
        cmd /c "mklink $kind`"$target`" `"$source`" >nul 2>nul"
        if ($LASTEXITCODE -eq 0) {
            Write-Host "Linked $target"
            return
        }
        if ($isDirectory) {
            # Junctions need no admin rights or Developer Mode.
            New-Item -ItemType Junction -Path $target -Target $source | Out-Null
        } else {
            [Console]::Error.WriteLine("Could not create a symbolic link at $target. " +
                'Turn on Developer Mode (Settings > System > For developers) or run PowerShell as administrator, then rerun.')
            exit 1
        }
    }
    Write-Host "Linked $target"
}

$instructions = Join-Path $root 'instructions.md'
$skills = Get-ChildItem -LiteralPath (Join-Path $root 'skills') -Directory

foreach ($phase in 'check', 'install') {
    Link $instructions (Join-Path $copilot 'copilot-instructions.md') $phase
    Link $instructions (Join-Path $claude 'CLAUDE.md') $phase
    Link $instructions (Join-Path $codex 'AGENTS.md') $phase
    foreach ($skill in $skills) {
        foreach ($directory in (Join-Path $copilot 'skills'), (Join-Path $claude 'skills'), (Join-Path $userHome '.agents\skills')) {
            Link $skill.FullName (Join-Path $directory $skill.Name) $phase
        }
    }
}

Write-Host 'tflow is linked. Start a new session to load it.'
