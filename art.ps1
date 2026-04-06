param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Args
)

if (-Not (Test-Path "artisan")) {
    Write-Host "Arquivo 'artisan' não encontrado neste diretório." -ForegroundColor Red
    exit 1
}

$command = "php artisan " + ($Args -join " ")

Invoke-Expression $command