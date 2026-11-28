if (Test-Path bin) {
    Remove-Item bin -Recurse -Force
}

New-Item -ItemType Directory -Path bin | Out-Null

$arquivos = @(
    Get-ChildItem src,test -Filter *.java -Recurse |
    ForEach-Object { $_.FullName }
)

javac -encoding UTF-8 -cp "lib/*" -d bin $arquivos

if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

java -cp "bin;lib/*" org.junit.runner.JUnitCore MoneyTest

exit $LASTEXITCODE