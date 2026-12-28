# CLAUDE 28-12-26 :: takes ONE picture, only when asked, and prints where it saved
# it. Only the monitor your mouse is on, shrunk if very wide: smaller is faster to
# save, send and read. Use -All for every monitor.
param([switch]$All)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Windows.Forms, System.Drawing

# Without this, a scaled display gives a cropped picture. Building the helper is
# slow, so it is built once and kept.
$dll = Join-Path $env:LOCALAPPDATA 'claude-look\dpi.dll'
if (-not (Test-Path $dll)) {
    New-Item -ItemType Directory -Force (Split-Path $dll) | Out-Null
    Add-Type -Name Dpi -Namespace Look -OutputAssembly $dll -MemberDefinition '[DllImport("user32.dll")] public static extern bool SetProcessDPIAware();'
}
Add-Type -Path $dll
[void][Look.Dpi]::SetProcessDPIAware()

$r = if ($All) { [System.Windows.Forms.SystemInformation]::VirtualScreen }
     else { [System.Windows.Forms.Screen]::FromPoint([System.Windows.Forms.Cursor]::Position).Bounds }
$shot = New-Object System.Drawing.Bitmap $r.Width, $r.Height
$g = [System.Drawing.Graphics]::FromImage($shot)
$g.CopyFromScreen($r.Location, [System.Drawing.Point]::Empty, $r.Size)
$g.Dispose()

$scale = [Math]::Min(1.0, 1600 / $r.Width)
if ($scale -lt 1) {
    $small = New-Object System.Drawing.Bitmap ([int]($r.Width * $scale)), ([int]($r.Height * $scale))
    $g = [System.Drawing.Graphics]::FromImage($small)
    $g.InterpolationMode = 'HighQualityBilinear'
    $g.DrawImage($shot, 0, 0, $small.Width, $small.Height)
    $g.Dispose(); $shot.Dispose(); $shot = $small
}
$file = Join-Path $env:TEMP 'claude-look.jpg'
$shot.Save($file, [System.Drawing.Imaging.ImageFormat]::Jpeg)
$shot.Dispose()
$file
