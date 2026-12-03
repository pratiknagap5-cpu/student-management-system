$ErrorActionPreference = "Stop"

$jdkBin = if ($env:JAVA_HOME -and (Test-Path (Join-Path $env:JAVA_HOME "bin\java.exe"))) {
    Join-Path $env:JAVA_HOME "bin"
} else {
    ""
}

$javac = if ($jdkBin) { Join-Path $jdkBin "javac.exe" } else { "javac" }
$java  = if ($jdkBin) { Join-Path $jdkBin "java.exe" } else { "java" }

if (-not (Test-Path "out\com\studentmgmt\Main.class")) {
    if (-not (Test-Path "out")) {
        New-Item -ItemType Directory -Path "out" | Out-Null
    }
    $srcFiles = Get-ChildItem -Path "src" -Recurse -Filter "*.java" | ForEach-Object { $_.FullName }
    & $javac -encoding UTF-8 -d "out" $srcFiles
}

& $java -cp "out" com.studentmgmt.Main
