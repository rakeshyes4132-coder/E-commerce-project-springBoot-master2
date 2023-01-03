
param(
    [string]$RepoPath = "C:\Users\rakes\Documents\TestRepo\E-commerce-project-springBoot-master2",
    [datetime]$StartDate = "2022-01-01",
    [datetime]$EndDate = "2022-05-31"
)

Set-Location $RepoPath

# Get all files in repo (except .git)
$allFiles = Get-ChildItem -Recurse -File | Where-Object { $_.FullName -notmatch '\\.git\\' }
$filesPerDay = [math]::Ceiling($allFiles.Count / ($EndDate - $StartDate).Days)

$index = 0
$currentDate = $StartDate

while ($currentDate -le $EndDate -and $index -lt $allFiles.Count) {
    $dayFiles = $allFiles[$index..([math]::Min($index + $filesPerDay - 1, $allFiles.Count - 1))]

    foreach ($file in $dayFiles) {
        # Make a tiny change to ensure Git detects a modification
        Add-Content $file.FullName "`n"  # adds an empty line
    }

    git add .

    # Format commit date (random time during the day)
    $hour = Get-Random -Minimum 9 -Maximum 18
    $minute = Get-Random -Minimum 0 -Maximum 59
    $second = Get-Random -Minimum 0 -Maximum 59
    $commitDate = (Get-Date $currentDate -Hour $hour -Minute $minute -Second $second -Format "yyyy-MM-ddTHH:mm:ss")

    # Set both Author and Committer dates
    $env:GIT_AUTHOR_DATE = $commitDate
    $env:GIT_COMMITTER_DATE = $commitDate
	$env:GIT_AUTHOR_NAME = $AuthorName
	$env:GIT_AUTHOR_EMAIL = $AuthorEmail
	$env:GIT_COMMITTER_NAME = $AuthorName
	$env:GIT_COMMITTER_EMAIL = $AuthorEmail

    git commit -m "Work on project ($($currentDate.ToString("yyyy-MM-dd")))"

    $index += $filesPerDay
    $currentDate = $currentDate.AddDays(1)
}

Write-Host "All commits created. Push to GitHub with:"
Write-Host "git push origin gradual-commits"




