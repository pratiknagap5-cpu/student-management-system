$ErrorActionPreference = "Stop"

$jdkBin = if ($env:JAVA_HOME -and (Test-Path (Join-Path $env:JAVA_HOME "bin\javac.exe"))) {
    Join-Path $env:JAVA_HOME "bin"
} else {
    ""
}

$javac = if ($jdkBin) { Join-Path $jdkBin "javac.exe" } else { "javac" }
$java  = if ($jdkBin) { Join-Path $jdkBin "java.exe" } else { "java" }

if (-not (Test-Path "out")) {
    New-Item -ItemType Directory -Path "out" | Out-Null
}
if (-not (Test-Path "out-test")) {
    New-Item -ItemType Directory -Path "out-test" | Out-Null
}

$srcFiles = Get-ChildItem -Path "src" -Recurse -Filter "*.java" | ForEach-Object { $_.FullName }
& $javac -encoding UTF-8 -d "out" $srcFiles

$testFiles = Get-ChildItem -Path "test" -Recurse -Filter "*.java" | ForEach-Object { $_.FullName }
& $javac -encoding UTF-8 -cp "out" -d "out-test" $testFiles

Write-Host "Running unit tests..."
& $java -ea -cp "out;out-test" com.studentmgmt.StudentServiceTest
Write-Host "Build and tests succeeded."
