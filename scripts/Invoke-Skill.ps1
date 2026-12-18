<#
.SYNOPSIS
PowerShell runner for standalone skill repository tst-visual-regression-snapshots.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/tst-visual-regression-snapshots'
)

$ErrorActionPreference = 'Stop'
$SkillId = '107'
$SkillSlug = 'tst-visual-regression-snapshots'
$RepoUrl = 'https://github.com/vbc-official/tst-visual-regression-snapshots.git'

$RequiredInputs = @(
    @{ Field = 'Target Surfaces'; Detail = 'Pages, routes, or Storybook stories to capture.' },
    @{ Field = 'Viewports and Themes'; Detail = 'Exact widths/heights (e.g., 375x812 mobile, 1440x900 desktop) and color schemes.' },
    @{ Field = 'Dynamic Elements'; Detail = 'Clocks, charts, videos, or random IDs that require freezing or masking.' },
    @{ Field = 'Diff Threshold'; Detail = 'Acceptable pixel/ratio tolerance (`maxDiffPixelRatio`) for anti-aliasing.' }
)
$Checklist = @(
    'Visual regression test spec with frozen animations and masked dynamic regions.',
    'Baseline screenshots generated in a CI-compatible environment.',
    'Multi-viewport coverage (desktop + mobile) for critical UI states.',
    'Documented command and workflow for reviewing and updating baselines.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Visual Regression Testing and Stable UI Screenshot Diffing'
            Category = 'Testing, Debugging & Quality'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
