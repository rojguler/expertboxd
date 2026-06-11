# Expertboxd | Premium Sinema Keşif Platformu 🎬

Expertboxd, sinemaseverler için özel olarak tasarlanmış, modern ve yüksek performanslı bir sinema ve dizi keşif platformudur. TMDB (The Movie Database) API entegrasyonu ile güçlendirilen bu sistem, kullanıcıların anlık ruh hallerine, enerji seviyelerine ve izleme alışkanlıklarına göre en doğru içeriği bulmalarını sağlayan **Gelişmiş Kural Tabanlı Karar Destek Sistemi (AI Expert Recommendation Engine)** ve **Etkileşimli Yapay Zekâ Asistanı (Chatbot)** barındırır.

> [!NOTE]  
> Bu proje, hem **Progresif Web Uygulaması (PWA)** standartlarında tarayıcı üzerinden hem de **C# ile derlenmiş özel masaüstü uygulaması (.exe)** olarak çalışabilen hibrit bir mimariye sahiptir.

---

## 🗺️ Sistem Mimarisi ve İş Akışı

Aşağıdaki şemada, platformun kullanıcı taleplerini nasıl işlediği ve kural tabanlı öneri motorunun nasıl çalıştığı gösterilmektedir:

```mermaid
graph TD
    A[Kullanıcı Girişi] --> B{Keşif Yöntemi Seçimi}
    B -->|AI Expert Search Panel| C[Mood, Energy, Genre, Format, Duration Seç]
    B -->|AI Chatbot Assistant| D[Sırasıyla 6 Soruluk Sihirbazı Yanıtla]
    B -->|Canlı Arama Barı| E[Debounced 500ms TMDB Arama Sorgusu]
    
    C --> F[Kural Tabanlı Karar Motoru]
    D --> F
    
    F --> G{API Sonuç Döndürdü mü?}
    G -->|Evet| H[Eşleşme Oranı % Match ile Grid Üzerinde Göster]
    G -->|Hayır| I[Yedek Arama Motoru Fallback Senaryoları]
    I -->|1. Kademe| J[Sinerji Türlerini OR Filtresiyle Esnet]
    I -->|2. Kademe| K[Min Oy/Puan Barajını Düşür ve Temel Türe Odaklan]
    J --> G
    K --> G
    
    H --> L[Detay Modalı & Fragman İzleme]
```

---

## 🚀 Öne Çıkan Temel Özellikler

### 1. Kural Tabanlı Akıllı Öneri Motoru (AI Expert Search)
Sıradan filtrelerin aksine, arkasında karmaşık karar kuralları barındıran bir algoritma çalışır:
*   **Ruh Hali (Mood) Sinerjileri:** Seçtiğiniz ruh haline göre sistem arka planda türleri birbirleriyle eşleştirir. Örneğin:
    *   `Thoughtful (Düşünceli)` veya `Sad (Üzgün)` seçildiğinde, minimum puan barajı **7.4**'e yükseltilir ve sorguya otomatik olarak **Drama** türü sinerjisi eklenir.
    *   `Happy (Mutlu)` seçildiğinde, **Komedi** türü otomatik olarak eklenerek minimum puan esnetilir.
    *   `Scared (Korkmuş)` seçildiğinde, TV şovları için **Gizem**, sinema için **Gerilim** sinerjisi tetiklenir.
*   **Enerji Seviyesi (Energy) Ayarlamaları:**
    *   `Low Energy (Düşük)` modunda sistem yüksek puanlı, sakin yapımları öne çıkarmak için puan barajını artırır ve listeyi **en yüksek puan alanlara** göre sıralar.
    *   `High Energy (Yüksek)` modunda ise **2005 sonrası** popüler, aksiyonu yüksek modern yapımları filtreler ve popülariteye göre sıralar.
*   **Süre (Duration) Kuralları:** Filmler için dakika sınırları (Kısa <95dk, Orta 95dk-140dk, Uzun >140dk) uygulanarak arama sınırlandırılır.
*   **Akıllı Hata Toleransı (Smart Fallback):** Eğer uygulanan katı kurallar sonucunda API'den 0 sonuç dönerse, sistem çökmek yerine aşamalı olarak kuralları esnetir (Synergy OR kapısına çevrilir, puan barajları düşürülür) ve kullanıcıya her zaman en yakın alternatifi sunar.
*   **Uyum Yüzdesi (% Match):** Önerilen her karta, uygulanan kurallarla ne kadar uyumlu olduğunu gösteren dinamik bir `%85 - %99 Match` rozeti eklenir.

### 2. Etkileşimli Chatbot Asistanı (Cinema Curator)
Ekranın sağ alt köşesindeki widget üzerinden erişilen bu chatbot, sinema küratörlüğünü oyunlaştırılmış bir diyalog sürecine dönüştürür:
*   Kullanıcıya sırasıyla **"Kiminle izliyorsun?", "Ruh halin nasıl?", "Enerjin ne durumda?", "Klasik mi modern mi?", "Tür tercihin nedir?"** gibi sorular sorarak dinamik seçenek butonları sunar.
*   Yazılan serbest metinlerdeki anahtar kelimeleri (film, dizi, korku, komedi vb.) gerçek zamanlı parse edip filtre durumuna yansıtır.
*   Analiz tamamlandığında chatbot penceresinde özel bir kart render edilir ve tek tıklamayla ana ekranın arka planı tamamen **"Bot Recommendations"** içerikleriyle güncellenir.

### 3. Kesintisiz Detay Modalı ve Fragman Oynatıcı
*   Herhangi bir içeriğe tıklandığında, sayfa yenilenmeden modern bir **cam efekti (glassmorphism)** detay modalı açılır.
*   Yapımın tam özeti, TMDB puanı, vizyon tarihi ve afişi listelenir.
*   Eğer yapımın resmi bir YouTube fragmanı varsa, **"▶ Watch Trailer"** butonu aktifleşir ve modal içinde açılan ikinci bir katmanda YouTube oynatıcısı yüklenerek kesintisiz izleme sunulur.

### 4. Gelişmiş PWA Desteği
*   **Çevrimdışı Çalışabilirlik:** `sw.js` (Service Worker) sayesinde statik dosyalar ve API sorguları önbelleğe alınır, bağlantı koptuğunda dahi uygulama arayüzü sorunsuz yüklenir.
*   **Yerel Kurulum:** Google Chrome, Microsoft Edge ve mobil tarayıcılarda navbar üzerinden anında **"Uygulamayı Yükle"** seçeneği belirir ve Expertboxd'ı cihazınıza bağımsız bir uygulama olarak kurmanızı sağlar.

---

## 🛠️ Kullanılan Teknolojiler

*   **Çekirdek Teknolojiler:** HTML5, Modern Vanilla CSS3, Vanilla ES6+ JavaScript.
*   **Tasarım Sistemi:** Letterboxd esintili premium karanlık tema, özel renk paleti:
    *   🟢 **Yeşil (`#00e054`):** Başarı durumları, aktif sekmeler, puanlamalar ve chatbot butonları.
    *   🟠 **Turuncu (`#ff8000`):** Uyum yüzdeleri (% Match) ve uyarı alanları.
    *   🔵 **Mavi (`#40bcf4`):** Odaklanma durumları ve yükleme animasyonları.
*   **Fontlar & İkonlar:** Plus Jakarta Sans (Google Fonts), FontAwesome v6.4.0.
*   **Veri Kaynağı:** The Movie Database (TMDB) API v3.
*   **Masaüstü Altyapısı:** C# .NET Framework (csc.exe derleyicisi yardımıyla oluşturulmuş özel penceresiz launcher).

---

## 📂 Dosya Yapısı ve Görevleri

*   📄 `index.html`: Uygulamanın tüm arayüz tasarımı, CSS kuralları, kural tabanlı AI motoru ve Chatbot mantığının yer aldığı ana dosya.
*   📄 `sw.js`: Çevrimdışı yetenekler, PWA önbellekleme ve arka plan güncellemelerini yöneten Service Worker.
*   📄 `manifest.json`: Uygulamanın mobil ve masaüstü işletim sistemlerinde yerel bir uygulama gibi görünmesini sağlayan PWA konfigürasyon dosyası.
*   📄 `baslat.bat`: Geliştiriciler ve yerel kullanıcılar için Python tabanlı hızlı HTTP sunucusunu `8002` portunda başlatan ve tarayıcıyı açan komut dosyası.
*   📄 `exe_yap.bat`: C# kodunu arka planda derleyerek Python sunucusunu entegre eden `Expertboxd.exe` dosyasını sıfırdan üreten derleme aracı.
*   ⚙️ `Expertboxd.exe`: Kullanıcının sisteminde hiçbir konsol penceresi açmadan Python sunucusunu arka planda çalıştırıp uygulamayı otomatik açan masaüstü başlatıcısı.

---

## 📦 Kurulum ve Çalıştırma Yöntemleri

### Yöntem A: Masaüstü Uygulaması Olarak Başlatma (Tavsiye Edilen)
En hızlı ve native deneyim için doğrudan ana dizindeki dosyayı çalıştırın:
1.  **`Expertboxd.exe`** dosyasına çift tıklayın.
2.  Arka planda sunucu sessizce başlatılacak ve varsayılan tarayıcınızda `http://localhost:8002` adresi açılacaktır.
3.  Kapatmak istediğinizde ekrandaki kontrol penceresinden "Tamam" butonuna basmanız yeterlidir (sunucuyu otomatik olarak sonlandırır).

### Yöntem B: Yerel Geliştirici Sunucusu (`baslat.bat`)
Geliştirme yaparken veya kodları test ederken:
1.  **`baslat.bat`** dosyasını çalıştırın.
2.  Konsolda sunucunun port 8002'de ayağa kalktığını göreceksiniz ve tarayıcınız otomatik açılacaktır.

> [!TIP]  
> Port **8002**, tarayıcıların PWA yükleme butonlarını ve Service Worker güncellemelerini önbellek çakışması olmadan en kararlı şekilde çalıştırması için özel olarak atanmıştır.

### Yöntem C: PWA Olarak Telefona veya Bilgisayara Kurma
1.  Uygulamayı tarayıcıda açtıktan sonra, sağ üstteki menüde yer alan **"Install App" (Uygulamayı Yükle)** butonuna tıklayın.
2.  Uygulama bilgisayarınıza veya telefonunuza masaüstü kısayolu, bağımsız pencere desteği ve yüksek çözünürlüklü özel ikonuyla (`icon.png`) kurulacaktır.

---

## ⚙️ API Anahtarı Güncelleme
Uygulama varsayılan olarak entegre bir TMDB API anahtarı ile çalışır. Kendi anahtarınızı tanımlamak isterseniz:
1.  `index.html` dosyasını açın.
2.  `813. satırda` bulunan `const API_KEY = '...'` değerini kendi TMDB API v3 anahtarınızla değiştirin.

---

Developed with ❤️ by **Expertboxd** Team for Cinema Lovers.
