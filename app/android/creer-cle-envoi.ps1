# Crée la clé d'envoi Play Store (upload key) de ZAKA, une seule fois.
#
# Lancer depuis PowerShell :
#   powershell -ExecutionPolicy Bypass -File app\android\creer-cle-envoi.ps1
#
# - La clé va dans %USERPROFILE%\zaka-cles\zaka-upload.jks, hors du dépôt.
# - Le mot de passe est demandé ici ; il est écrit dans app\android\key.properties (ignoré par git),
#   que Gradle lit pour signer l'AAB.
# - Sauvegardez le fichier .jks ET le mot de passe dans un coffre (gestionnaire de mots de passe,
#   clé USB rangée) : sans eux, il faut demander à Google de réinitialiser la clé d'envoi.

$ErrorActionPreference = 'Stop'

$keyDir = Join-Path $env:USERPROFILE 'zaka-cles'
$jks = Join-Path $keyDir 'zaka-upload.jks'
$props = Join-Path $PSScriptRoot 'key.properties'

if (Test-Path $jks) { throw "La clé existe déjà : $jks. Ne la recréez pas, elle est liée au Play Store." }
if (-not (Get-Command keytool -ErrorAction SilentlyContinue)) { throw "keytool introuvable : installez un JDK (Java 17 ou plus)." }

Write-Host 'Mot de passe de la clé : 8 caractères minimum, lettres, chiffres et signes simples, sans espace ni \.'
$first = [System.Net.NetworkCredential]::new('', (Read-Host 'Mot de passe' -AsSecureString)).Password
$second = [System.Net.NetworkCredential]::new('', (Read-Host 'Confirmez' -AsSecureString)).Password
if ($first -ne $second) { throw 'Les deux saisies sont différentes.' }
if ($first -notmatch '^[\x21-\x5B\x5D-\x7E]{8,}$') { throw 'Mot de passe refusé : 8 caractères minimum, sans espace, sans \ ni accent.' }

New-Item -ItemType Directory -Force $keyDir | Out-Null
$env:ZAKA_UPLOAD_KEY_PASSWORD = $first
try {
    keytool -genkeypair -keystore $jks -storetype PKCS12 -alias upload `
        -keyalg RSA -keysize 2048 -validity 10000 `
        -dname 'CN=ZAKA, O=ZAKA, C=BF' `
        -storepass:env ZAKA_UPLOAD_KEY_PASSWORD -keypass:env ZAKA_UPLOAD_KEY_PASSWORD
    if ($LASTEXITCODE -ne 0) { throw 'keytool a échoué.' }
} finally {
    Remove-Item Env:\ZAKA_UPLOAD_KEY_PASSWORD -ErrorAction SilentlyContinue
}

# Java lit ce fichier en ISO-8859-1 : pas de BOM, barres obliques dans le chemin.
$content = @(
    "storePassword=$first"
    "keyPassword=$first"
    'keyAlias=upload'
    "storeFile=$($jks -replace '\\', '/')"
) -join "`n"
[System.IO.File]::WriteAllText($props, $content + "`n", [System.Text.Encoding]::ASCII)

Write-Host ''
Write-Host "Clé créée : $jks"
Write-Host "Configuration : $props"
Write-Host 'Sauvegardez maintenant la clé et son mot de passe dans un endroit sûr.'
