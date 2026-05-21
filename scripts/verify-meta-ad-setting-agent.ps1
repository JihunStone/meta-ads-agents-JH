param(
    [string]$Root = "."
)

$ErrorActionPreference = "Stop"

function Resolve-ProjectPath {
    param([string]$Path)
    if ([System.IO.Path]::IsPathRooted($Path)) {
        return [System.IO.Path]::GetFullPath($Path)
    }
    return [System.IO.Path]::GetFullPath((Join-Path (Get-Location) $Path))
}

function Read-Text {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        throw "Missing required file: $Path"
    }
    return Get-Content -LiteralPath $Path -Raw -Encoding UTF8
}

function Assert-Match {
    param(
        [string]$Content,
        [string]$Pattern,
        [string]$Message
    )
    if ($Content -notmatch $Pattern) {
        throw $Message
    }
}

$rootPath = Resolve-ProjectPath $Root
$agentPath = Join-Path $rootPath ".codex\agents\meta-ad-setting.toml"
$skillPath = Join-Path $rootPath ".codex\skills\meta-ad-setting\SKILL.md"
$agentsMdPath = Join-Path $rootPath "AGENTS.md"

$agent = Read-Text $agentPath
$skill = Read-Text $skillPath
$agentsMd = Read-Text $agentsMdPath

# Native agent TOML essentials
Assert-Match $agent '(?m)^name\s*=\s*"meta-ad-setting"' 'Agent TOML is missing name field for meta-ad-setting.'
Assert-Match $agent '(?m)^description\s*=\s*".+' "Agent TOML is missing description."
Assert-Match $agent '(?ms)^developer_instructions\s*=\s*""".+"""' "Agent TOML is missing developer_instructions multiline block."

# Skill essentials
Assert-Match $skill '(?m)^name:\s*meta-ad-setting\s*$' "Skill frontmatter is missing name: meta-ad-setting."
Assert-Match $skill '\$meta-ad-setting' 'Skill is missing the invocation string meta-ad-setting.'
Assert-Match $skill '입력 브리프 템플릿|input brief|Recommended brief' "Skill is missing the brief/input template section."
Assert-Match $skill '출력 계약|output_contract|Output contract' "Skill is missing the output contract section."
Assert-Match $skill '검증 루프|verification' "Skill is missing the verification section."
Assert-Match $skill '캠페인 전략/구조안' "Skill is missing campaign strategy/structure output."
Assert-Match $skill 'Ads Manager 단계별 세팅 가이드' "Skill is missing Ads Manager setup guide output."
Assert-Match $skill 'API 자동화 설계안' "Skill is missing API automation design output."
Assert-Match $skill '픽셀/CAPI/이벤트/권한/심사 QA 체크리스트' "Skill is missing Pixel/CAPI/event/permission/review QA checklist output."

# Safety and source freshness requirements in both surfaces where appropriate
$combined = $agent + "`n" + $skill + "`n" + $agentsMd
Assert-Match $combined '실제 광고 집행 금지|do not spend money|Never perform live API calls|advertising spend' "Safety text must prohibit live spend or production mutation."
Assert-Match $combined '토큰 저장 금지|Never store|secrets?[^\r\n]+(store|저장)|저장하거나 파일에 쓰지 않습니다' "Safety text must prohibit token/secret storage."
Assert-Match $combined 'API 호출 전 승인|explicit user approval|사용자 명시 승인|approval gate' "Safety text must require approval before API calls or mutating actions."
Assert-Match $combined 'PAUSED' "Safety text must require default PAUSED behavior."
Assert-Match $combined '공식 문서 최신성 확인|official Meta documentation|latest official Meta|checked date' "Guidance must require checking current official Meta docs."

# Routing file essentials
Assert-Match $agentsMd '\$meta-ad-setting' 'AGENTS.md is missing meta-ad-setting skill routing.'
Assert-Match $agentsMd 'meta-ad-setting' "AGENTS.md is missing meta-ad-setting agent routing."
Assert-Match $agentsMd 'Meta|Facebook|Ads Manager|Marketing API' "AGENTS.md is missing Meta ads routing context."

Write-Host "PASS: meta-ad-setting agent/skill project files verified."
Write-Host "Root: $rootPath"
Write-Host "Checked:"
Write-Host " - $agentPath"
Write-Host " - $skillPath"
Write-Host " - $agentsMdPath"



