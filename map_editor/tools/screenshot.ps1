param(
    [int]$PosX = 40,
    [int]$PosY = 24,
    [int]$WinW = 1400,
    [int]$WinH = 940,
    [string]$OutFile = "D:/Gba/map_editor/verify/shot.png"
)
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Shot32 {
  [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
  [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int cmd);
  [DllImport("user32.dll")] public static extern bool MoveWindow(IntPtr h, int x, int y, int w, int t, bool repaint);
  [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
  public struct RECT { public int L, T, R, B; }
}
"@
$proc = Get-Process map_editor -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $proc) { Write-Output "NO_PROCESS"; exit 1 }
$handle = $proc.MainWindowHandle
[Shot32]::ShowWindow($handle, 9) | Out-Null
[Shot32]::MoveWindow($handle, $PosX, $PosY, $WinW, $WinH, $true) | Out-Null
[Shot32]::SetForegroundWindow($handle) | Out-Null
Start-Sleep -Milliseconds 700
$rect = New-Object Shot32+RECT
[Shot32]::GetWindowRect($handle, [ref]$rect) | Out-Null
$rectW = $rect.R - $rect.L
$rectH = $rect.B - $rect.T
Write-Output ("rect=" + $rect.L + "," + $rect.T + "," + $rect.R + "," + $rect.B + " size=" + $rectW + "x" + $rectH)
$bmp = New-Object System.Drawing.Bitmap $rectW, $rectH
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($rect.L, $rect.T, 0, 0, $bmp.Size)
$bmp.Save($OutFile, [System.Drawing.Imaging.ImageFormat]::Png)
Write-Output ("saved " + $OutFile)
