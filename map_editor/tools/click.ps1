param(
    [int]$X,
    [int]$Y,
    [switch]$Double,
    [switch]$Wheel,
    [switch]$Move,
    [int]$Delta = 1
)
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Mouse32 {
  [DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
  [DllImport("user32.dll")] public static extern void mouse_event(uint flags, uint dx, uint dy, int data, UIntPtr extra);
}
"@
[Mouse32]::SetCursorPos($X, $Y) | Out-Null
Start-Sleep -Milliseconds 200
if ($Move) {
    Write-Output ("moved " + $X + "," + $Y)
    exit 0
}
if ($Wheel) {
    [Mouse32]::mouse_event(0x0800, 0, 0, ($Delta * 120), [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 250
} elseif ($Double) {
    [Mouse32]::mouse_event(0x0002, 0, 0, 0, [UIntPtr]::Zero)
    [Mouse32]::mouse_event(0x0004, 0, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 80
    [Mouse32]::mouse_event(0x0002, 0, 0, 0, [UIntPtr]::Zero)
    [Mouse32]::mouse_event(0x0004, 0, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 250
} else {
    [Mouse32]::mouse_event(0x0002, 0, 0, 0, [UIntPtr]::Zero)
    [Mouse32]::mouse_event(0x0004, 0, 0, 0, [UIntPtr]::Zero)
    Start-Sleep -Milliseconds 250
}
Write-Output ("clicked " + $X + "," + $Y)
