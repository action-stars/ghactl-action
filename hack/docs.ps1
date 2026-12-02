$ErrorActionPreference = "Stop"

$actionPath = "./action.yml"
$readmePath = "./README.md"

# Generate documentation using actdocs
$docs = @(& actdocs generate --omit $actionPath)
if ($LASTEXITCODE -ne 0) {
  throw "actdocs failed for $actionPath
}

$startMarker = "<!-- actdocs:start -->"
$endMarker = "<!-- actdocs:end -->"

# Read the entire README content
$readmeContent = @(Get-Content $readmePath)

# Find the start and end index of the section to replace
$startIndex = [Array]::IndexOf($readmeContent, $startMarker)
$endIndex = [Array]::IndexOf($readmeContent, $endMarker)

# If the markers are found, replace the content
if ($startIndex -ge 0 -and $endIndex -gt $startIndex) {
  # Extract the content before and after the section to replace
  $beforeContent = @($readmeContent[0..$startIndex])
  $afterContent = @($readmeContent[$endIndex..($readmeContent.Length - 1)])

  # Create the new content with the replaced section
  $newContent = $beforeContent + $docs + @("") + $afterContent

  # Write the new content back to the README file
  ($newContent -Join "`n") + "`n" | Set-Content $readmePath -Encoding UTF8 -NoNewline
}
else {
  Write-Warning "Markers for '${name}' not found in ${readmePath}"
}

exit 0
