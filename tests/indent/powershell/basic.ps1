function Get-Thing {
    foreach ($i in $items) {
        if ($i -gt 1) {
            Write-Host "a"
        } else {
            Write-Host "b"
        }
    }
    $table = @{
        A = 1
        B = 2
    }
    return $table
}
