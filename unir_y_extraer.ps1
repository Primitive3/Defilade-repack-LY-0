# Defilade repack por LY-0 - descomprimir (PowerShell 5+)
$ErrorActionPreference = 'Stop'
$dir = $PSScriptRoot
$files = Get-ChildItem "$dir\Defilade_repack_LY-0.7z.part*" | Sort-Object Name
if ($files.Count -lt 5) { Write-Host 'Faltan partes del archivo. Deben estar las 5 (part001 a part005) en la misma carpeta.' -ForegroundColor Red; exit 1 }
$out = Join-Path $dir 'Defilade_repack_LY-0.7z'
Write-Host ('Uniendo ' + $files.Count + ' partes...')
if (Test-Path $out) { Remove-Item $out -Force }
$newLen = [System.IO.File]::Create($out)
foreach ($f in $files) {
  $in = [System.IO.File]::OpenRead($f.FullName)
  $in.CopyTo($newLen)
  $in.Close()
  Write-Host ('  + ' + $f.Name)
}
$newLen.Close()
$sha = (Get-FileHash $out -Algorithm SHA256).Hash
if ($sha -ne '2A7541D42DA4AD25D7D2965B070ADA7739C14DAB46647BA01CD29463E10E367B') {
  Write-Host 'ALERTA: el SHA256 no coincide, alguna parte esta danaada o incompleta.' -ForegroundColor Yellow
} else {
  Write-Host 'SHA256 verificado OK.' -ForegroundColor Green
}
Write-Host 'Extrayendo con 7-Zip...'
$7z = 'C:\Program Files\7-Zip\7z.exe'
if (!(Test-Path $7z)) { $7z = (Get-Command 7z -ErrorAction SilentlyContinue).Source }
if ($7z) {
  & $7z x -y -o"$dir" $out
} else {
  Write-Host 'No se encontro 7-Zip. Extrae Defilade_repack_LY-0.7z a mano con cualquier gestor y borra las partes.' -ForegroundColor Yellow
  exit 0
}
Remove-Item $out -Force
Write-Host 'Listo. Ejecuta INSTALAR.bat para jugar.' -ForegroundColor Green
