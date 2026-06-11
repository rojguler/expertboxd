@echo off
setlocal
echo Expertboxd EXE Olusturuluyor...
echo.

:: C# Kodunu Yaz
echo using System; > App.cs
echo using System.Diagnostics; >> App.cs
echo using System.Windows.Forms; >> App.cs
echo using System.Runtime.InteropServices; >> App.cs
echo public class Program { >> App.cs
echo     [DllImport("user32.dll")] >> App.cs
echo     static extern bool ShowWindow(IntPtr hWnd, int nCmdShow); >> App.cs
echo     [DllImport("kernel32.dll")] >> App.cs
echo     static extern IntPtr GetConsoleWindow(); >> App.cs
echo     public static void Main() { >> App.cs
echo         IntPtr hWnd = GetConsoleWindow(); >> App.cs
echo         ShowWindow(hWnd, 0); // Konsolu gizle >> App.cs
echo         Process server = new Process(); >> App.cs
echo         server.StartInfo.FileName = "python.exe"; >> App.cs
echo         server.StartInfo.Arguments = "-m http.server 8002"; >> App.cs
echo         server.StartInfo.WindowStyle = ProcessWindowStyle.Hidden; >> App.cs
echo         server.Start(); >> App.cs
echo         Process.Start("http://localhost:8002"); >> App.cs
echo         MessageBox.Show("Expertboxd Calisiyor!\n\nProgrami kapatmak icin Tamam'a basin (Sunucu da kapanacaktir).", "Expertboxd Desktop"); >> App.cs
echo         if (!server.HasExited) server.Kill(); >> App.cs
echo     } >> App.cs
echo } >> App.cs

:: Windows C# Derleyicisini Bul ve Calistir
set "csc=C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
if not exist "%csc%" set "csc=C:\Windows\Microsoft.NET\Framework\v4.0.30319\csc.exe"

echo Derleniyor...
"%csc%" /target:winexe /out:Expertboxd.exe App.cs

if exist Expertboxd.exe (
    echo.
    echo BASARILI! Expertboxd.exe olusturuldu.
    echo Artik bu dosyayi hocana verebilirsin.
    del App.cs
) else (
    echo.
    echo HATA: Derleme yapilamadi. Lutfen Python'in yuklu oldugundan emin olun.
)
pause
