# Detect repeated Kerberos pre-authentication failures (Event ID 4771)
# Run in an elevated PowerShell session on the domain controller.
# Lab detection example; not a production account-lockout control.

$TimeWindow = (Get-Date).AddMinutes(-5)
$Threshold = 3

# Retrieve recent Kerberos pre-authentication failure events.
$Events = Get-WinEvent -FilterHashtable @{
    LogName   = 'Security'
    Id        = 4771
    StartTime = $TimeWindow
} -ErrorAction SilentlyContinue

# Extract named event fields from each event's XML.
$Failures = foreach ($Event in $Events) {
    [xml]$Xml = $Event.ToXml()
    $Data = @{}

    foreach ($Item in $Xml.Event.EventData.Data) {
        $Data[$Item.Name] = $Item.'#text'
    }

    # 0x18 commonly indicates invalid Kerberos pre-authentication data.
    if ($Data['Status'] -eq '0x18') {
        [PSCustomObject]@{
            Time     = $Event.TimeCreated
            Account  = $Data['TargetUserName']
            SourceIP = $Data['IpAddress']
            Failure  = $Data['Status']
            EventID  = $Event.Id
        }
    }
}

# Group events by account and source address; alert at the threshold.
$Alerts = $Failures |
    Group-Object Account, SourceIP |
    Where-Object { $_.Count -ge $Threshold }

if ($Alerts) {
    foreach ($Alert in $Alerts) {
        Write-Host "`n[ALERT] Repeated Kerberos failures detected!" -ForegroundColor Red
        $Alert.Group | Format-Table Time,Account,SourceIP,Failure,EventID -AutoSize
        Write-Host "Failure Count: $($Alert.Count)"
    }
} else {
    Write-Host "No repeated Kerberos failures detected." -ForegroundColor Green
}
