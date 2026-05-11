param(
    [Parameter(Mandatory=$true)]
    [ValidateSet("claude", "claude-project", "openclaw-workspace", "openclaw-personal", "openclaw-managed", "codex-project", "codex-global", "harness-project", "all-personal")]
    [string]$Target,

    [string]$Repo = (Get-Location).Path
)

$SkillName = "product-opportunity-analyst"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoDir = Resolve-Path (Join-Path $ScriptDir "..")
$SrcSkillDir = Join-Path $RepoDir "skills/$SkillName"

function Copy-Dir($src, $dest) {
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    $srcReal = (Resolve-Path $src).Path
    $destReal = (Resolve-Path $dest).Path
    if ($srcReal -eq $destReal) {
        Write-Host "Already in place: $dest"
        return
    }
    Get-ChildItem -Path $dest -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    Copy-Item -Path (Join-Path $src "*") -Destination $dest -Recurse -Force
    Write-Host "Installed $SkillName -> $dest"
}

function Append-If-Missing($dest, $marker, $block) {
    $parent = Split-Path -Parent $dest
    if ($parent) { New-Item -ItemType Directory -Force -Path $parent | Out-Null }
    if (-not (Test-Path $dest)) {
        Set-Content -Path $dest -Value $block -Encoding UTF8
        Write-Host "Created $dest"
    } else {
        $content = Get-Content -Raw -Path $dest
        if ($content -notmatch [regex]::Escape($marker)) {
            Add-Content -Path $dest -Value "`n$block" -Encoding UTF8
            Write-Host "Appended guidance to $dest"
        } else {
            Write-Host "Already configured: $dest"
        }
    }
}

if (-not (Test-Path $SrcSkillDir)) {
    throw "Cannot find source skill directory: $SrcSkillDir"
}

switch ($Target) {
    "claude" {
        Copy-Dir $SrcSkillDir (Join-Path $HOME ".claude/skills/$SkillName")
    }
    "claude-project" {
        Copy-Dir $SrcSkillDir (Join-Path $Repo ".claude/skills/$SkillName")
    }
    "openclaw-workspace" {
        Copy-Dir $SrcSkillDir (Join-Path $Repo "skills/$SkillName")
    }
    "openclaw-personal" {
        Copy-Dir $SrcSkillDir (Join-Path $HOME ".agents/skills/$SkillName")
    }
    "openclaw-managed" {
        Copy-Dir $SrcSkillDir (Join-Path $HOME ".openclaw/skills/$SkillName")
    }
    "codex-project" {
        Copy-Dir $SrcSkillDir (Join-Path $Repo "skills/$SkillName")
        $block = @"
<!-- product-opportunity-analyst:start -->
## Product Opportunity Analyst Skill

When evaluating product ideas, niche SaaS opportunities, AI tools, automation workflows, MVP scope, pricing, landing page copy, or validation plans, read and follow:

````text
skills/$SkillName/SKILL.md
````

Always identify the buyer, workflow, purchase reason, current workaround, MVP boundary, pricing hypothesis, validation plan, and risks.
<!-- product-opportunity-analyst:end -->
"@
        Append-If-Missing (Join-Path $Repo "AGENTS.md") "product-opportunity-analyst:start" $block
    }
    "codex-global" {
        $codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME ".codex" }
        Copy-Dir $SrcSkillDir (Join-Path $codexHome "skills/$SkillName")
        $block = @"
<!-- product-opportunity-analyst:start -->
## Product Opportunity Analyst Skill

When the user asks about product ideas, niche SaaS, AI tools, automation workflows, MVP scope, pricing, landing page copy, or validation plans, use the Product Opportunity Analyst process.

If accessible, read:

````text
$codexHome/skills/$SkillName/SKILL.md
````

Core rule: a product is a purchase reason. Identify the exact buyer, workflow, pain, current workaround, paid outcome, MVP boundary, pricing hypothesis, validation plan, and risks.
<!-- product-opportunity-analyst:end -->
"@
        Append-If-Missing (Join-Path $codexHome "AGENTS.md") "product-opportunity-analyst:start" $block
    }
    "harness-project" {
        Copy-Dir $SrcSkillDir (Join-Path $Repo "skills/$SkillName")
        $agentsBlock = @"
<!-- product-opportunity-analyst:start -->
## Product Opportunity Analyst Skill

When evaluating product ideas, niche SaaS opportunities, AI tools, automation workflows, MVP scope, pricing, landing page copy, or validation plans, read and follow:

````text
skills/$SkillName/SKILL.md
````
<!-- product-opportunity-analyst:end -->
"@
        $claudeBlock = @"
<!-- product-opportunity-analyst:start -->
## Product Opportunity Analyst Skill

Use ``skills/$SkillName/SKILL.md`` for product opportunity analysis, MVP scope, pricing, landing page copy, and validation plans.
<!-- product-opportunity-analyst:end -->
"@
        Append-If-Missing (Join-Path $Repo "AGENTS.md") "product-opportunity-analyst/SKILL.md" $agentsBlock
        Append-If-Missing (Join-Path $Repo "CLAUDE.md") "product-opportunity-analyst" $claudeBlock
        New-Item -ItemType Directory -Force -Path (Join-Path $Repo ".github") | Out-Null
        New-Item -ItemType Directory -Force -Path (Join-Path $Repo ".cursor/rules") | Out-Null
        Copy-Item (Join-Path $RepoDir ".github/copilot-instructions.md") (Join-Path $Repo ".github/copilot-instructions.md") -Force
        Copy-Item (Join-Path $RepoDir ".cursor/rules/product-opportunity-analyst.mdc") (Join-Path $Repo ".cursor/rules/product-opportunity-analyst.mdc") -Force
        Write-Host "Installed Harness-style project files -> $Repo"
    }
    "all-personal" {
        Copy-Dir $SrcSkillDir (Join-Path $HOME ".claude/skills/$SkillName")
        Copy-Dir $SrcSkillDir (Join-Path $HOME ".agents/skills/$SkillName")
        & $PSCommandPath -Target codex-global
    }
}
