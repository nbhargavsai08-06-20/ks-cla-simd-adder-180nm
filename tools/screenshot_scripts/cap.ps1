# Window capture for the VLSI report screenshots (Bhargav Sai N, 2025102032).
# cap.ps1 -mode list                      : print visible window titles
# cap.ps1 -title <substring> -out <png> [-w 1600 -h 1000] : move/resize that window, bring it forward, capture it
param([switch]$minall, [switch]$pw, [switch]$client, [string]$mode = 'cap', [string]$title = '', [string]$out = '', [int]$w = 0, [int]$h = 0, [int]$x = 40, [int]$y = 40)
Add-Type -AssemblyName System.Drawing
Add-Type @"
using System; using System.Runtime.InteropServices; using System.Text;
public class W {
 [DllImport("user32.dll")] public static extern bool SetProcessDPIAware();
 public delegate bool EnumProc(IntPtr h, IntPtr l);
 [DllImport("user32.dll")] public static extern bool EnumWindows(EnumProc f, IntPtr l);
 [DllImport("user32.dll")] public static extern int GetWindowText(IntPtr h, StringBuilder s, int n);
 [DllImport("user32.dll")] public static extern bool IsWindowVisible(IntPtr h);
 [DllImport("user32.dll")] public static extern bool GetWindowRect(IntPtr h, out RECT r);
 [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
 [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int c);
 [DllImport("user32.dll")] public static extern bool MoveWindow(IntPtr h, int x, int y, int w, int hh, bool r);
 [DllImport("user32.dll")] public static extern bool PrintWindow(IntPtr h, IntPtr hdc, uint f);
 [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr h, out RECT r);
 [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref PT p);
 [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h, IntPtr a, int x, int y, int cx, int cy, uint f);
 [DllImport("user32.dll")] public static extern void keybd_event(byte k, byte s, uint f, UIntPtr e);
 public struct PT { public int X, Y; }
 public struct RECT { public int L, T, R, B; }
}
"@
[W]::SetProcessDPIAware() | Out-Null
$wins = New-Object System.Collections.ArrayList
$cb = [W+EnumProc]{ param($hh, $l) if ([W]::IsWindowVisible($hh)) { $sb = New-Object System.Text.StringBuilder 512; [W]::GetWindowText($hh, $sb, 512) | Out-Null; if ($sb.Length -gt 0) { [void]$wins.Add(@($hh, $sb.ToString())) } }; return $true }
[W]::EnumWindows($cb, [IntPtr]::Zero) | Out-Null
if ($mode -eq 'list') { foreach ($v in $wins) { $r = New-Object W+RECT; [W]::GetWindowRect($v[0], [ref]$r) | Out-Null; "{0} | {1},{2},{3},{4}" -f $v[1], $r.L, $r.T, $r.R, $r.B }; exit 0 }
$m = $wins | Where-Object { $_[1] -like "*$title*" } | Select-Object -First 1
if (-not $m) { "NOWINDOW $title"; exit 2 }
$hw = $m[0]; if ($minall) { $sh = New-Object -ComObject Shell.Application; $sh.MinimizeAll(); Start-Sleep -Milliseconds 800 }; [W]::ShowWindow($hw, 9) | Out-Null
if ($w -gt 0) { [W]::MoveWindow($hw, $x, $y, $w, $h, $true) | Out-Null }
[W]::keybd_event(0x12,0,0,[UIntPtr]::Zero); [W]::keybd_event(0x12,0,2,[UIntPtr]::Zero); [W]::SetWindowPos($hw, [IntPtr](-1), 0,0,0,0, 0x0013) | Out-Null; [W]::SetForegroundWindow($hw) | Out-Null; Start-Sleep -Milliseconds 1500
$r = New-Object W+RECT; [W]::GetWindowRect($hw, [ref]$r) | Out-Null
if ($client -and -not $pw) { $c = New-Object W+RECT; [W]::GetClientRect($hw, [ref]$c) | Out-Null; $p = New-Object W+PT; [W]::ClientToScreen($hw, [ref]$p) | Out-Null; $r.L = $p.X; $r.T = $p.Y; $r.R = $p.X + $c.R; $r.B = $p.Y + $c.B }
$bw = $r.R - $r.L; $bh = $r.B - $r.T
$bmp = New-Object System.Drawing.Bitmap $bw, $bh; $g = [System.Drawing.Graphics]::FromImage($bmp)
if ($pw) { $hdc = $g.GetHdc(); [W]::PrintWindow($hw, $hdc, 2) | Out-Null; $g.ReleaseHdc($hdc) } else { $g.CopyFromScreen($r.L, $r.T, 0, 0, (New-Object System.Drawing.Size $bw, $bh)) }
[W]::SetWindowPos($hw, [IntPtr](-2), 0,0,0,0, 0x0013) | Out-Null; $g.Dispose(); $bmp.Save($out, [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose(); if ($minall -and $env:CAP_RESTORE -eq '1') { $sh.UndoMinimizeAll() }
"CAPTURED '{0}' {1}x{2} -> {3}" -f $m[1], $bw, $bh, $out
