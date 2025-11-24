param([string]$query)

# Use DuckDuckGo HTML version (User Requested)
$url = "https://html.duckduckgo.com/html/?q=$query"
$outputFile = "$env:TEMP\win10_sim_browser_results.txt"

# Enforce TLS 1.2
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

try {
    $userAgent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36"
    
    $response = Invoke-WebRequest -Uri $url -UserAgent $userAgent -UseBasicParsing
    $content = $response.Content

    # DuckDuckGo HTML results are usually in <a class="result__a">Title</a>
    $titles = [regex]::Matches($content, '<a[^>]*class="result__a"[^>]*>(.*?)</a>') | ForEach-Object {
        $_.Groups[1].Value -replace '<[^>]+>', '' -replace '&amp;', '&' -replace '&#39;', "'" -replace '&quot;', '"'
    }

    $finalOutput = @()
    $finalOutput += "DuckDuckGo: $query"
    $finalOutput += "--------------------------------------------------"
    
    $count = 1
    foreach ($title in $titles) {
        if ($count -le 6) {
            $finalOutput += "[$count] $title"
            $finalOutput += ""
            $count++
        }
    }

    if ($finalOutput.Count -eq 2) {
        $finalOutput += "No results found."
    }

    $finalOutput | Out-File -FilePath $outputFile -Encoding UTF8
} catch {
    "Error: $_" | Out-File -FilePath $outputFile -Encoding UTF8
}
