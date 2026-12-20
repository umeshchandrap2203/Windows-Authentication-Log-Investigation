
# Project: Windows Authentication Log Investigation
# Purpose: Extract and correlate Windows authentication events
# Event IDs: 4624 (Success), 4625 (Failure)
# Requires elevated PowerShell privileges

Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    ID = 4624,4625
    StartTime = (Get-Date).AddHours(-2)
} | ForEach-Object {
    $xml = [xml]$_.ToXml()
    $data = @{}

    foreach ($item in $xml.Event.EventData.Data) {
        $data[$item.Name] = $item.'#text'
    }

    if ($data['TargetUserName'] -eq 'labuser01') {
        [PSCustomObject]@{
            Timestamp = $_.TimeCreated
            EventID   = $_.Id
            Username  = $data['TargetUserName']
            LogonType = $data['LogonType']
            SourceIP  = $data['IpAddress']
            SubStatus = $data['SubStatus']
            Result    = if ($_.Id -eq 4624) {
                'Success'
            } else {
                'Failure'
            }
        }
    }
} | Sort-Object Timestamp | Format-Table -AutoSize
