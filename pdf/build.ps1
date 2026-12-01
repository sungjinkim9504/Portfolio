# 배포용 PDF 만들기: pdf/portfolio.html → files/김성진_Mobile_Portfolio_2026.pdf
# 글꼴은 Windows에 설치된 Noto Sans KR · Noto Serif KR · Consolas를 씁니다(PDF 안에 포함됨).
$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $PSScriptRoot 'portfolio.html'
$out = Join-Path $root 'files\김성진_Mobile_Portfolio_2026.pdf'
New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null
$chrome = 'C:\Program Files\Google\Chrome\Application\chrome.exe'
if (-not (Test-Path $chrome)) { $chrome = 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe' }
$url = 'file:///' + ($src -replace '\\', '/')
& $chrome --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=8000 "--print-to-pdf=$out" $url | Out-Null
Write-Output "PDF: $out"
