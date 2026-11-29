$cipxPath = "./FlexSpace/cipx"
$publishPath = "./FlexSpace/bin/Release/net8.0/publish"

dotnet publish ./FlexSpace/FlexSpace.csproj -c Release

if (Test-Path -Path $cipxPath)
{
    Remove-Item $cipxPath -Recurse -Force
}

New-Item -Path $cipxPath -ItemType Directory

$compress = @{
  Path = "$publishPath/*"
  DestinationPath = "$cipxPath/FlexSpace.cipx"
  Force = $True
}
Compress-Archive @compress

pwsh -ep bypass "./tools/generate-md5.ps1" $cipxPath