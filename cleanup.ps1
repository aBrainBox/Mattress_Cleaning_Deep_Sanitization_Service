$htmlFiles = Get-ChildItem -Filter *.html
foreach ($file in $htmlFiles) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    
    $newContent = $content -replace '`n\s*<span>&bull;\s*', "`r`n                <span>"
    $newContent = $newContent -replace '<span>&bull;\s*', "<span>"
    
    $newContent = $newContent.Replace('ÃƒÂ¢Ã¢â€šÂ¬Ã‚Â¢ ', '')
    $newContent = $newContent.Replace('Ã¢â‚¬Â¢ ', '')
    $newContent = $newContent.Replace('Ã¢â‚¬Â¢', '')
    
    if ($newContent -cne $content) {
        Set-Content -Path $file.FullName -Value $newContent -Encoding UTF8
        Write-Host "Cleaned in $($file.Name)"
    }
}
