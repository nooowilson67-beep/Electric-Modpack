param(
    [Parameter(Mandatory=$true)][string]$OwlJar,
    [string]$MinecraftRoot = (Join-Path $env:APPDATA '.minecraft'),
    [string]$OutputJar = (Join-Path $PSScriptRoot '..\..\Electric-Animal-Garden-Owl-Compat-1.0.0.jar')
)
$ErrorActionPreference = 'Stop'
$sourceRoot = Join-Path $PSScriptRoot 'src'
$compileRoot = Join-Path $PSScriptRoot 'build'
$classes = Join-Path $compileRoot 'classes'
$stubSource = Join-Path $compileRoot 'stubs\net\neoforged\api\distmarker\Dist.java'
$stubClasses = Join-Path $compileRoot 'stub-classes'
$libs = Join-Path $MinecraftRoot 'libraries'
$loader = Join-Path $libs 'net\neoforged\fancymodloader\loader\4.0.45\loader-4.0.45.jar'
$bus = Join-Path $libs 'net\neoforged\bus\8.0.5\bus-8.0.5.jar'
$neo = Join-Path $libs 'net\neoforged\neoforge\21.1.264\neoforge-21.1.264-universal.jar'
$mc = Join-Path $libs 'net\minecraft\client\1.21.1-20240808.144430\client-1.21.1-20240808.144430-srg.jar'
foreach ($path in @($OwlJar,$loader,$bus,$neo,$mc)) { if (-not (Test-Path -LiteralPath $path)) { throw "Required build input missing: $path" } }
$jdkCandidates = @('C:\Program Files\Android\Android Studio\jbr\bin\javac.exe','C:\Program Files\Eclipse Adoptium\jdk-21.0.10.7-hotspot\bin\javac.exe')
$javac = $jdkCandidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
if (-not $javac) { $cmd = Get-Command javac.exe -ErrorAction SilentlyContinue; if ($cmd) { $javac = $cmd.Source } }
if (-not $javac) { throw 'JDK 21 javac.exe was not found.' }
Remove-Item -LiteralPath $compileRoot -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path $classes,$stubClasses,(Split-Path $stubSource -Parent) | Out-Null
$stub = "package net.neoforged.api.distmarker; public enum Dist { CLIENT, DEDICATED_SERVER }"
[IO.File]::WriteAllText($stubSource,$stub,[Text.UTF8Encoding]::new($false))
& $javac -proc:none -encoding UTF-8 -d $stubClasses $stubSource
if ($LASTEXITCODE -ne 0) { throw 'Failed to compile compile-time Dist stub.' }
$cp = @($stubClasses,$loader,$bus,$neo,$mc,$OwlJar) -join ';'
$javaSources = @((Join-Path $sourceRoot 'com\electric\compat\owl\ElectricOwlCompat.java'),(Join-Path $sourceRoot 'com\electric\compat\owl\OwlClientRegistration.java'))
& $javac -proc:none -encoding UTF-8 -classpath $cp -d $classes $javaSources
if ($LASTEXITCODE -ne 0) { throw 'Failed to compile Electric Owl compatibility mod.' }
if (Test-Path (Join-Path $classes 'net\neoforged\api\distmarker\Dist.class')) { throw 'Compile-only stub leaked into output classes.' }
$metadata = Join-Path $PSScriptRoot 'resources\META-INF\neoforge.mods.toml'
$notice = Join-Path $PSScriptRoot 'NOTICE.md'
if (-not (Test-Path $metadata) -or -not (Test-Path $notice)) { throw 'Metadata or notice is missing.' }
$jarTool = Join-Path (Split-Path $javac -Parent) 'jar.exe'
if (-not (Test-Path $jarTool)) { throw 'jar.exe was not found beside javac.exe.' }
$out = [IO.Path]::GetFullPath($OutputJar)
New-Item -ItemType Directory -Force -Path (Split-Path $out -Parent) | Out-Null
Remove-Item -LiteralPath $out -Force -ErrorAction SilentlyContinue
$stage = Join-Path $compileRoot 'stage'
New-Item -ItemType Directory -Force -Path (Join-Path $stage 'META-INF'),(Join-Path $stage 'com\electric\compat\owl') | Out-Null
Copy-Item -LiteralPath $metadata -Destination (Join-Path $stage 'META-INF\neoforge.mods.toml')
Copy-Item -LiteralPath $notice -Destination (Join-Path $stage 'NOTICE.md')
Copy-Item -Path (Join-Path $classes 'com\electric\compat\owl\*.class') -Destination (Join-Path $stage 'com\electric\compat\owl')
Push-Location $stage
try { & $jarTool --create --file $out -C $stage .; if ($LASTEXITCODE -ne 0) { throw 'jar.exe failed to package compatibility mod.' } }
finally { Pop-Location }
Write-Output "Built: $out"
Get-FileHash -LiteralPath $out -Algorithm SHA1
Get-FileHash -LiteralPath $out -Algorithm SHA256