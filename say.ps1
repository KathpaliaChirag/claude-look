# CLAUDE 28-12-26 :: reads text aloud with the voice built into Windows.
# The text arrives on standard input, so quotes in it cannot break the command.
# It hands the talking to a hidden second process and returns at once, so Claude
# does not sit waiting for the sentence to finish.
param([string]$Speak)
if ($Speak) {
    Add-Type -AssemblyName System.Speech
    $voice = New-Object System.Speech.Synthesis.SpeechSynthesizer
    $voice.Rate = 2
    $voice.Speak((Get-Content -Raw -Encoding UTF8 $Speak))
    exit
}
$file = Join-Path $env:TEMP 'claude-look-say.txt'
[Console]::In.ReadToEnd() | Set-Content -Encoding UTF8 $file
Start-Process powershell -WindowStyle Hidden -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`" -Speak `"$file`""
