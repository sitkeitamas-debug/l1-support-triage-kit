param(
    [Parameter(Mandatory = $true)]
    [string]$SamAccountName
)

if (-not (Get-Module -ListAvailable -Name ActiveDirectory)) {
    Write-Warning "Az ActiveDirectory modul nincs telepítve ezen a gépen (RSAT szükséges)."
    exit 1
}

Import-Module ActiveDirectory

$user = Get-ADUser -Identity $SamAccountName -Properties Enabled, LockedOut, PasswordExpired, PasswordLastSet, MemberOf -ErrorAction Stop

[PSCustomObject]@{
    Felhasznalo       = $user.SamAccountName
    TeljesNev         = $user.Name
    Aktiv             = $user.Enabled
    Zarolt            = $user.LockedOut
    JelszoLejart      = $user.PasswordExpired
    UtolsoJelszocsere = $user.PasswordLastSet
    Csoportok         = ($user.MemberOf | ForEach-Object { ($_ -split ',')[0] -replace '^CN=' }) -join ", "
} | Format-List
