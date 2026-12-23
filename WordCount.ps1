# Word count for the capstone report, laid out to match 7_word_count_table.md.
# Limit: 6,000 words +/- 10%, excluding references, diagrams, code and appendices.
# Pages are read in SUMMARY.md order. Everything from the "End of Report" line
# onwards is excluded, so appendix pages belong after 6_references.md.

$src = Join-Path $PSScriptRoot 'robertsweetman-capstone-2027/src'

$coverPages = @('0_project_title.md', '1_contents.md')
$referencesPage = '6_references.md'
$pageLimits = @{ '2_summary.md' = 500 }
$minWords = 5400
$maxWords = 6600

function Get-WordCount([string]$text)
{
    $text = $text -replace '(?m)^[ \t]*```.*$', ' '                         # code fences
    $text = $text -replace '!\[[^\]]*\]\([^)]*\)', ' '                      # images
    $text = $text -replace '\[([^\]]*)\]\([^)]*\)', '$1'                    # links: keep the text only
    $text = $text -replace '</?[a-zA-Z][a-zA-Z0-9]*(\s[^>]*)?/?>', ' '      # HTML tags
    $text = $text -replace '(?m)^\s*\d+\.\s', ' '                           # list numbers
    $text = $text -replace '\|', ' '                                        # table borders
    # Requiring a letter or digit skips leftover markdown such as ##, - and ---
    return [regex]::Matches($text, '\S*[\p{L}\p{N}]\S*').Count
}

# Counts the words in every match of $pattern, then removes the matches from $text
function Split-Words([ref]$text, [string]$pattern)
{
    $count = 0
    foreach ($match in [regex]::Matches($text.Value, $pattern))
    {
        $count += Get-WordCount $match.Groups[1].Value
    }
    $text.Value = $text.Value -replace $pattern, ''
    return $count
}

function Write-Row([string]$label, [string]$value, [string]$colour = 'Gray')
{
    Write-Host ('  {0,-44}{1,6}' -f $label, $value) -ForegroundColor $colour
}

$summary = Get-Content (Join-Path $src 'SUMMARY.md') -Raw -Encoding UTF8
$pages = [regex]::Matches($summary, '\]\((?:\./)?([^)]+\.md)\)') | ForEach-Object { $_.Groups[1].Value }

$cover = 0; $diagrams = 0; $code = 0; $references = 0; $afterEnd = 0; $final = 0
$guidance = 0
$endReached = $false

Write-Host 'Report pages'
foreach ($page in $pages)
{
    $content = Get-Content (Join-Path $src $page) -Raw -Encoding UTF8
    $content = $content -replace '<!--[\s\S]*?-->', ''
    $content = $content -replace '<style[\s\S]*?</style>', ''

    if ($endReached)
    {
        $afterEnd += Get-WordCount $content
        continue
    }

    $parts = [regex]::Split($content, '(?m)^(?=End of Report[ \t]*\r?$)')
    if ($parts.Count -gt 1)
    {
        $endReached = $true
        $content = $parts[0]
        $afterEnd += Get-WordCount $parts[1]
    }

    # Unfilled template prompts: whole lines in the form *[...]*
    $guidance += Split-Words ([ref]$content) '(?m)^[ \t]*\*\[(.*)\]\*[ \t]*\r?$'
    $diagrams += Split-Words ([ref]$content) '(?m)^[ \t]*```mermaid[^\n]*\n([\s\S]*?)^[ \t]*```[ \t]*\r?$'
    $code += Split-Words ([ref]$content) '(?m)^[ \t]*```[^\n]*\n([\s\S]*?)^[ \t]*```[ \t]*\r?$'

    $words = Get-WordCount $content
    if ($coverPages -contains $page) { $cover += $words; continue }
    if ($page -eq $referencesPage) { $references += $words; continue }

    $final += $words
    $limit = $pageLimits[$page]
    if ($limit -and $words -gt $limit)
    {
        Write-Row $page "$words / $limit (over by $($words - $limit))" 'Red'
    }
    elseif ($limit)
    {
        Write-Row $page "$words / $limit"
    }
    else
    {
        Write-Row $page $words
    }
}

if (-not $endReached)
{
    Write-Host "No 'End of Report' line found, so the final word count can't be worked out." -ForegroundColor Red
    exit 1
}

Write-Host ''
Write-Host 'Word Count Table'
Write-Row 'Total word count' ($cover + $diagrams + $code + $references + $afterEnd + $final)
Write-Row 'Coversheet, contents and diagram labels' ($cover + $diagrams)
Write-Row 'From "End of Report" onwards' $afterEnd
Write-Row 'References (no row in the table)' $references
Write-Row 'Code blocks (no row in the table)' $code
Write-Row 'Final submitted word count' $final
Write-Row 'Tolerance range' "$minWords - $maxWords"

Write-Host ''
if ($guidance -gt 0)
{
    Write-Host "Ignored $guidance words of template prompts - delete these before submitting" -ForegroundColor Yellow
}

if ($final -gt $maxWords)
{
    Write-Host "Whoops!! $($final - $maxWords) words over the maximum - Time to get Editing!!" -ForegroundColor Red
}
elseif ($final -lt $minWords)
{
    Write-Host "$($minWords - $final) words to go to reach the minimum - Keep Going! You can do it!"
}
else
{
    Write-Host 'Within the tolerance range!' -ForegroundColor Green
}
