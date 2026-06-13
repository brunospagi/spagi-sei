param(
  [Parameter(Mandatory = $true)]
  [ValidateSet("sei", "sip")]
  [string]$Database,

  [Parameter(Mandatory = $true)]
  [string]$SqlFile,

  [string]$RootPassword = "root"
)

$resolvedSqlFile = Resolve-Path -LiteralPath $SqlFile -ErrorAction Stop

Get-Content -LiteralPath $resolvedSqlFile -Raw |
  docker compose exec -T db mysql -uroot "-p$RootPassword" $Database

