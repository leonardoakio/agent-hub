# Com -All, apaga também as contas e os dados do hub e tira a pasta do PATH se ficar vazia.
param([switch]$All)
$installer = Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) 'install.ps1'
if ($All) { & $installer -Purge } else { & $installer -Uninstall }
exit $LASTEXITCODE
