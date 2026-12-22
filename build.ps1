# Gera o index.html final (arquivo único) a partir de src/template.html + assets/*.jpg
# Uso: clique com o botão direito > "Executar com o PowerShell"
#   ou: powershell -ExecutionPolicy Bypass -File build.ps1
$base = Split-Path -Parent $MyInvocation.MyCommand.Path
$utf8 = New-Object System.Text.UTF8Encoding($false)
$tpl = [IO.File]::ReadAllText("$base\src\template.html", $utf8)
$sig = [Convert]::ToBase64String([IO.File]::ReadAllBytes("$base\assets\fundo-assinatura.jpg"))
$wa  = [Convert]::ToBase64String([IO.File]::ReadAllBytes("$base\assets\fundo-whatsapp.jpg"))
$out = $tpl.Replace("%%SIG_B64%%", $sig).Replace("%%WA_B64%%", $wa)
[IO.File]::WriteAllText("$base\index.html", $out, $utf8)
Write-Host "index.html gerado ($((Get-Item "$base\index.html").Length) bytes)"
