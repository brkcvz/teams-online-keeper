@echo off
title Teams Online Keeper - Durdurmak icin bu pencereyi kapat
color 0a
echo.
echo   ___   ___   _  __   ___  __ __  ____
echo  ^| _ ) ^| _ \ ^| ^|/ /  / __^| \ V / ^|_  /
echo  ^| _ \ ^|   / ^| ' ^<  ^| (__   \_/   / /
echo  ^|___/ ^|_^|_\ ^|_^|\_\  \___^|        /__/
echo.
echo  ============================================
echo    TEAMS ONLINE KEEPER - AKTIF
echo  ============================================
echo    Her 60 saniyede mouse hareket ettirilir.
echo    Ekran kilidi engellenir.
echo    Durdurmak icin bu pencereyi kapat.
echo  ============================================
echo.

set PS1=%TEMP%\teams_keeper_%RANDOM%.ps1

(
echo Add-Type -TypeDefinition @"
echo using System;
echo using System.Runtime.InteropServices;
echo public class WinHelper {
echo     // Mouse input icin
echo     [StructLayout^(LayoutKind.Sequential^)] public struct MOUSEINPUT { public int dx, dy; public uint mouseData, dwFlags, time; public IntPtr dwExtraInfo; }
echo     [StructLayout^(LayoutKind.Sequential^)] public struct INPUT { public uint type; public MOUSEINPUT mi; }
echo     [DllImport^("user32.dll"^)] public static extern uint SendInput^(uint n, INPUT[] inp, int size^);
echo     public const uint INPUT_MOUSE = 0;
echo     public const uint MOUSEEVENTF_MOVE = 0x0001;
echo     public static void Jiggle^(int px^) {
echo         INPUT[] inp = new INPUT[1];
echo         inp[0].type = INPUT_MOUSE;
echo         inp[0].mi.dwFlags = MOUSEEVENTF_MOVE;
echo         inp[0].mi.dx = px; inp[0].mi.dy = 0;
echo         SendInput^(1, inp, Marshal.SizeOf^(typeof^(INPUT^)^)^);
echo     }
echo     // Ekran kilidi ve uyku modunu engelleme icin
echo     [DllImport^("kernel32.dll"^)] public static extern uint SetThreadExecutionState^(uint esFlags^);
echo     public const uint ES_CONTINUOUS       = 0x80000000;
echo     public const uint ES_SYSTEM_REQUIRED  = 0x00000001;
echo     public const uint ES_DISPLAY_REQUIRED = 0x00000002;
echo     public static void PreventSleep^(^) {
echo         SetThreadExecutionState^(ES_CONTINUOUS ^| ES_SYSTEM_REQUIRED ^| ES_DISPLAY_REQUIRED^);
echo     }
echo     public static void AllowSleep^(^) {
echo         SetThreadExecutionState^(ES_CONTINUOUS^);
echo     }
echo }
echo "@
echo.
echo # Uyku ve ekran kilidini engelle
echo [WinHelper]::PreventSleep^(^) ^| Out-Null
echo Write-Host "Ekran kilidi engellendi." -ForegroundColor Yellow
echo Write-Host "Mouse input aktif." -ForegroundColor Yellow
echo Write-Host "Durdurmak icin pencereyi kapat." -ForegroundColor Green
echo Write-Host ""
echo.
echo try {
echo     while ^($true^) {
echo         [WinHelper]::Jiggle^(20^)
echo         Start-Sleep -Milliseconds 500
echo         [WinHelper]::Jiggle^(-20^)
echo         $ts = Get-Date -Format 'HH:mm:ss'
echo         Write-Host "[$ts] Aktif tutuldu." -ForegroundColor Cyan
echo         Start-Sleep -Seconds 60
echo     }
echo } finally {
echo     # Pencere kapaninca normal ayarlara don
echo     [WinHelper]::AllowSleep^(^) ^| Out-Null
echo     Write-Host "Durduruldu. Sistem ayarlari normale dondu." -ForegroundColor Red
echo }
) > "%PS1%"

powershell -NoExit -NoProfile -ExecutionPolicy Bypass -File "%PS1%"
del "%PS1%" 2>nul
