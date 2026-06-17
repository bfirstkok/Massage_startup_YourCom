$From = "@gmail.com"
$To = "@gmail.com"
$AppPassword = ""

$ComputerName = "Desktop_"
$UserName = ""
$Time = Get-Date -Format "dd/MM/yyyy HH:mm:ss"
$LogFile = "C:\Scripts\startup-mail-log.txt"

$Subject = "Welcome back, First - your PC is ready"

$Body = @"
Welcome back, First

Desktop_ is now online.
Everything is ready for you.

Computer: $ComputerName
User: $UserName
Time: $Time

Let's make today a good day.
"@

$SecurePassword = ConvertTo-SecureString $AppPassword -AsPlainText -Force
$Credential = New-Object System.Management.Automation.PSCredential($From, $SecurePassword)

try {
    Send-MailMessage `
      -From $From `
      -To $To `
      -Subject $Subject `
      -Body $Body `
      -SmtpServer "smtp.gmail.com" `
      -Port 587 `
      -UseSsl `
      -Credential $Credential `
      -Encoding UTF8 `
      -ErrorAction Stop

    Add-Content $LogFile "[$Time] Mail sent successfully"
}
catch {
    Add-Content $LogFile "[$Time] Failed: $($_.Exception.Message)"
}