<#
.SYNOPSIS
PowerShell runner for standalone skill repository pro-goal-execution-12week-year.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pro-goal-execution-12week-year'
)

$ErrorActionPreference = 'Stop'
$SkillId = '485'
$SkillSlug = 'pro-goal-execution-12week-year'
$RepoUrl = 'https://github.com/vbc-official/pro-goal-execution-12week-year.git'

$RequiredInputs = @(
    @{ Field = '1-3 Priority Outcomes'; Detail = 'The top 1 to 3 concrete goals to achieve in the next 12 weeks and why they matter.' },
    @{ Field = 'Weekly Time Capacity'; Detail = 'Realistic hours per week available for sprint tactics outside baseline obligations.' },
    @{ Field = 'Current Baseline Metrics'; Detail = 'Starting point for each goal (e.g., current subscribers, revenue, portfolio projects, fitness baseline).' },
    @{ Field = 'Accountability Setup'; Detail = 'Solo review, accountability partner, or weekly peer check-in group.' }
)
$Checklist = @(
    '1-to-3 Goal 12-Week Blueprint with Lag and Lead indicators.',
    'Week-by-week tactical execution matrix (Weeks 1-12).',
    'Automated/printable Weekly Execution Scorecard targeting >=85%.',
    'Weekly Accountability Meeting (WAM) agenda and Week 13 retrospective template.'
)

$WorkflowSteps = @(
    @{ Step = 'Define Vision and Lock 1-3 Sprint Goals'; Actions = @('Write a concise 3-year and 12-week aspiration statement to anchor emotional motivation.', 'Convert each goal into a measurable 12-week Lag Indicator (e.g., ''Publish 12 technical articles'' or ''Close 3 freelance clients'').') },
    @{ Step = 'Translate Goals into Weekly Lead Tactics'; Actions = @('Break each goal into 2-4 repeatable weekly Lead Tactics with exact quantities and target days (e.g., ''Send 15 tailored pitches every Mon/Wed'').', 'Audit total tactic hours against weekly time capacity and cut low-leverage tasks.') },
    @{ Step = 'Build the 12-Week Tactical Plan & Scorecard'; Actions = @('Map tactics across Weeks 1-12, accounting for any known travel or holidays.', 'Set up a simple Weekly Execution Score table: (Completed Tactics / Planned Tactics) * 100%.') },
    @{ Step = 'Install Weekly Accountability & Block Time'; Actions = @('Assign every weekly tactic to a specific Performance Block on the calendar.', 'Create a 15-minute Monday/Sunday Weekly Accountability Meeting (WAM) agenda.') },
    @{ Step = 'Plan Week 13 Review & Celebration'; Actions = @('Reserve Week 13 as a buffer/retrospective week to score overall sprint results, extract lessons, and design the next 12-week cycle.', 'Schedule a meaningful reward or celebration for hitting >=85% execution regardless of external variance.') }
)
$Rules = @(
    'Weekly Execution Score = (Number of Weekly Tactics Completed / Total Weekly Tactics Planned) * 100%.',
    '85% Threshold Rule: Consistent 85%+ execution predicts goal success; <65% signals overcommitment or unclear tactics.',
    '3-Goal Ceiling: Never run more than 3 goals in a single 12-week sprint (2 is often optimal).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Breaking Annual Goals into High-Accountability 12-Week Year Sprints'
            Category = 'Career, Productivity & Creator'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
