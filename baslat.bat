@echo off
echo Expertboxd Yerel Sunucu Baslatiliyor...
echo.
echo ONEMLI: Tarayici onbellegini kirmak icin port 8002 kullaniliyor.
echo.
echo Tarayici otomatik olarak acilacak. Kurulum butonunu simdi gorebileceksiniz.
echo.
start http://localhost:8002
python -m http.server 8002
