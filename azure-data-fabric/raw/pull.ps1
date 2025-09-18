$pattern = "\.svg-([^\{]+?)\{background-image:url\(data:[^;]+;base64,([a-zA-Z0-9=+]+)\)"

#Invoke-WebRequest -Uri "https://adf.azure.com/sprite.69c32ec01c2167a1.css" -OutFile "sprites.css"
$content = Get-Content .\sprites.css
$matches = [Regex]::Matches($content, $pattern)
$count = $matches.Count
Write-Output ("Found ${count} matches")

foreach($m in $matches) {
    $name = $m.Groups[1].Value
    $fileName = "${name}.svg"
    $base64 = $m.Groups[2].Value
    $svg = [System.Text.Encoding]::ASCII.GetString([System.Convert]::FromBase64String($base64))
    Write-Output ("Writing ${fileName}")
    Set-Content $fileName -Value $svg
}
