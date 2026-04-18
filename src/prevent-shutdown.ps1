param([ValidateSet('start','stop')]$Action='start')

$sig = @'
[DllImport("kernel32.dll")]
public static extern uint SetThreadExecutionState(uint esFlags);
'@
$ES = Add-Type -MemberDefinition $sig -Name Power -Namespace Win32 -PassThru

$ES_CONTINUOUS        = [uint32]"0x80000000"
$ES_SYSTEM_REQUIRED   = [uint32]"0x00000001"
$ES_DISPLAY_REQUIRED  = [uint32]"0x00000002"
$ES_AWAYMODE_REQUIRED = [uint32]"0x00000040"

$flagFile = "$env:TEMP\prevent-shutdown.flag"

if ($Action -eq 'stop') {
    Remove-Item $flagFile -ErrorAction SilentlyContinue
    [void]$ES::SetThreadExecutionState($ES_CONTINUOUS)
    Write-Host "Shutdown prevention OFF."
    Start-Sleep 2
    exit
}

shutdown /a 2>$null
New-Item $flagFile -Force | Out-Null
Write-Host "Shutdown prevention ON."

[void]$ES::SetThreadExecutionState($ES_CONTINUOUS -bor $ES_SYSTEM_REQUIRED -bor $ES_DISPLAY_REQUIRED -bor $ES_AWAYMODE_REQUIRED)

try {
    while (Test-Path $flagFile) {
        shutdown /a 2>$null
        Start-Sleep -Seconds 5
    }
} finally {
    [void]$ES::SetThreadExecutionState($ES_CONTINUOUS)
}
