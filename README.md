Windows Startup Email Alert

สคริปต์สำหรับส่งอีเมลแจ้งเตือนเข้า Gmail อัตโนมัติ เมื่อเปิดเครื่อง Windows หรือเข้าสู่ระบบ Windows

โปรเจกต์นี้ใช้ PowerShell ส่งอีเมลผ่าน Gmail SMTP และใช้ไฟล์ .bat สำหรับเรียกสคริปต์ตอนเปิดเครื่อง

Features
ส่งอีเมลแจ้งเตือนเมื่อเปิดเครื่อง
แสดงชื่อเครื่อง ชื่อผู้ใช้ และเวลาเปิดเครื่อง
บันทึก log การส่งอีเมล
ใช้งานง่ายด้วยไฟล์ .ps1 และ .bat
เหมาะสำหรับแจ้งเตือนว่า PC / Notebook ถูกเปิดใช้งาน
Files
startup-email-alert/
├─ phone-email-alert.ps1
├─ startup-email-alert.bat
└─ README.md
Requirements
Windows 10 / Windows 11
PowerShell
Gmail Account
เปิด 2-Step Verification ในบัญชี Google
Gmail App Password
How to create Gmail App Password
เข้า Google Account
ไปที่ Security
เปิด 2-Step Verification
เข้าเมนู App passwords
สร้าง App Password ใหม่
คัดลอกรหัส 16 หลัก

ตัวอย่างรหัสที่ Google แสดง:

abcd efgh ijkl mnop

เมื่อนำไปใส่ในไฟล์ PowerShell ให้ลบช่องว่างออก:

$AppPassword = "abcdefghijklmnop"
Setup

แก้ไขไฟล์ phone-email-alert.ps1

$From = "your-email@gmail.com"
$To = "your-email@gmail.com"
$AppPassword = "YOUR_APP_PASSWORD_HERE"

$ComputerName = "Desktop_Bfirstkok"
$UserName = "Bfirstkok"
$Time = Get-Date -Format "dd/MM/yyyy HH:mm:ss"
$LogFile = "$PSScriptRoot\startup-mail-log.txt"

$Subject = "Welcome back, First - your PC is ready"

$Body = @"
Welcome back, First

Desktop_Bfirstkok is now online.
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
BAT file

ไฟล์ startup-email-alert.bat

@echo off
powershell -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0phone-email-alert.ps1"

คำสั่ง %~dp0 หมายถึงโฟลเดอร์เดียวกับไฟล์ .bat
ดังนั้นสามารถเก็บไฟล์ .ps1 และ .bat ไว้ใน folder เดียวกันได้

Test manually

เปิด PowerShell ในโฟลเดอร์โปรเจกต์ แล้วรัน:

powershell -ExecutionPolicy Bypass -File ".\phone-email-alert.ps1"

หรือดับเบิลคลิกไฟล์:

startup-email-alert.bat

ถ้าทำงานสำเร็จ จะมีไฟล์ log ถูกสร้างขึ้น:

startup-mail-log.txt

ตัวอย่าง log:

[17/06/2026 18:30:22] Mail sent successfully
Run on Windows startup
กด Win + R
พิมพ์:
shell:startup
กด Enter
วางไฟล์ startup-email-alert.bat หรือ shortcut ของไฟล์ .bat ลงในโฟลเดอร์ Startup
เมื่อเปิดเครื่องหรือเข้าสู่ระบบ Windows ไฟล์ .bat จะเรียกใช้งาน phone-email-alert.ps1 อัตโนมัติ
Recommended folder structure

แนะนำให้เก็บไฟล์ไว้แบบนี้:

C:\Scripts\startup-email-alert\
├─ phone-email-alert.ps1
├─ startup-email-alert.bat
└─ startup-mail-log.txt

จากนั้นเอา shortcut ของ startup-email-alert.bat ไปไว้ใน Startup folder

Security Warning

อย่าอัปโหลด App Password จริงขึ้น GitHub

ควรเปลี่ยนจาก:

$AppPassword = "realpasswordhere"

เป็น:

$AppPassword = "YOUR_APP_PASSWORD_HERE"

ถ้าเผลออัป App Password จริงขึ้น GitHub ให้รีบลบ App Password ตัวนั้นใน Google Account แล้วสร้างใหม่ทันที

Troubleshooting
File not found

ถ้าเจอ error:

The argument ... to the -File parameter does not exist

ให้ตรวจสอบว่าไฟล์ .ps1 อยู่ในโฟลเดอร์เดียวกับไฟล์ .bat

ไฟล์ .bat ควรใช้คำสั่งนี้:

powershell -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0phone-email-alert.ps1"
Gmail authentication failed

ถ้าเจอ error เกี่ยวกับ login หรือ authentication ให้ตรวจสอบว่า:

เปิด 2-Step Verification แล้ว
ใช้ Gmail App Password ไม่ใช่รหัส Gmail ปกติ
App Password ต้องเป็น 16 หลักติดกัน ไม่มีช่องว่าง
Thai text is broken

ถ้าภาษาไทยเพี้ยนใน PowerShell ให้ใช้ภาษาอังกฤษก่อน หรือบันทึกไฟล์เป็น UTF-8 with BOM ด้วย VS Code

License

MIT License
