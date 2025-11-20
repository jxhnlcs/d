# PowerShell script para executar com code page UTF-8 e rodar dub
Set-Location -Path (Split-Path -Parent $MyInvocation.MyCommand.Path)
Set-Location ..
chcp 65001
dub run
