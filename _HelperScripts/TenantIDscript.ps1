# Path to the input text file
$file = read-host "Enter the path to the input text file (e.g., C:\path\to\your\file.txt):"
$resultfile = read-host "Enter the path to the output CSV file (e.g., C:\path\to\your\output.csv):"

# Read the file content
$content = Get-Content $file

# Create an empty list to hold results
$results = @()

# Parse the file
$studentName = ""
$tenantID = ""

foreach ($line in $content) {

    if ($line -match 'student_name\s*=\s*"([^"]+)"') {
        $studentName = $Matches[1]
    }

    if ($line -match 'tenant_id\s*=\s*"([^"]+)"') {
        $tenantID = $Matches[1]
    }

    # When we reach the end of a block, save the record
    if ($line -match '^\}') {
        if ($studentName -and $tenantID) {
            $results += [PSCustomObject]@{
                student_name = $studentName
                tenant_id    = $tenantID
            }
        }
        # Reset for next block
        $studentName = ""
        $tenantID = ""
    }
}

# Export to CSV
$results | Export-Csv -Path $resultfile -NoTypeInformation