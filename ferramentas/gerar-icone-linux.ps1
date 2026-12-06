# Quiz Bíblico - Linux: gera o ícone linux\quiz-biblico.png (256 px, usado no menu) a partir de ui\icone.svg
# (desenha 512 px com o Microsoft Edge e reduz). Mesmo desenho dos outros apps. Roda no Windows.
# Uso (na raiz do repositório): powershell -ExecutionPolicy Bypass -File ferramentas\gerar-icone-linux.ps1
Add-Type -AssemblyName System.Drawing
$raiz = Split-Path -Parent $PSScriptRoot
$svg  = Join-Path $raiz 'ui\icone.svg'
$edge = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
$tmp  = Join-Path $env:TEMP 'quiz-icone-linux'
New-Item -ItemType Directory -Force $tmp | Out-Null
$svgTexto = [IO.File]::ReadAllText($svg, [Text.Encoding]::UTF8)
$html = "<!DOCTYPE html><html><head><meta charset='utf-8'><style>html,body{margin:0;background:transparent}" +
        "div{width:512px;height:512px;border-radius:0;overflow:hidden}svg{width:512px;height:512px;display:block}</style></head>" +
        "<body><div>$svgTexto</div></body></html>"
$pagina = Join-Path $tmp 'quadrado.html'
[IO.File]::WriteAllText($pagina, $html, (New-Object Text.UTF8Encoding $false))
$origem = Join-Path $tmp 'quadrado-512.png'
& $edge --headless --disable-gpu --hide-scrollbars --default-background-color=00000000 `
  --user-data-dir="$tmp\perfil" --window-size=512,512 "--screenshot=$origem" ('file:///' + ($pagina -replace '\\', '/')) 2>$null | Out-Null
Start-Sleep -Milliseconds 400
$grande = [Drawing.Image]::FromFile($origem)
$n = 256
$bmp = New-Object Drawing.Bitmap $n, $n, ([Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g = [Drawing.Graphics]::FromImage($bmp)
$g.InterpolationMode = [Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
$g.SmoothingMode = [Drawing.Drawing2D.SmoothingMode]::HighQuality
$g.PixelOffsetMode = [Drawing.Drawing2D.PixelOffsetMode]::HighQuality
$g.Clear([Drawing.Color]::Transparent)
$g.DrawImage($grande, 0, 0, $n, $n)
$g.Dispose()
$destPng = Join-Path $raiz 'linux\quiz-biblico.png'
$bmp.Save($destPng, [Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose(); $grande.Dispose()
"$destPng  ${n}x${n}"
