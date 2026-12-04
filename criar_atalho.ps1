# Cria na área de trabalho o atalho "Pedidos": abre o app numa janela própria do Chrome
# (perfil separado) e grava tela inteira + som do sistema + microfone sem perguntar.
# Atenção: esse perfil libera tela, câmera e microfone sem perguntar. Use-o só para o Pedidos.
$pasta  = $PSScriptRoot
$chrome = @("$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
            "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
            "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $chrome) { Write-Host "Chrome não encontrado."; exit 1 }
$url    = ([Uri]::new((Join-Path $pasta "index.html"))).AbsoluteUri
$perfil = Join-Path $env:LOCALAPPDATA "PedidosApp"
$sh  = New-Object -ComObject WScript.Shell
$lnk = $sh.CreateShortcut((Join-Path ([Environment]::GetFolderPath("Desktop")) "Pedidos.lnk"))
$lnk.TargetPath   = $chrome
$lnk.Arguments    = "--user-data-dir=`"$perfil`" --app=`"$url`" --auto-select-desktop-capture-source=`"Tela 1`" --use-fake-ui-for-media-stream --no-first-run --no-default-browser-check"
$lnk.IconLocation = (Join-Path $pasta "icone.ico") + ",0"
$lnk.WorkingDirectory = $pasta
$lnk.Save()
Write-Host "Atalho criado na área de trabalho."
