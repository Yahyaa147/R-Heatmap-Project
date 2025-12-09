# Titanic Hayatta Kalma Analizi Projesi (R & Plumber API)

**Öğrenci Bilgileri:**
*   **Ad Soyad:** Yahya Özden
*   **Öğrenci No:** 231118008
*   **Bölüm:** Yazılım Mühendisliği
*   **Ders Sorumluları:** Nurettin Şenyer & Ömer Durmuş

🔗 **LinkedIn Paylaşımı:** [Gönderiyi Görüntüle](https://www.linkedin.com/posts/yahya-%C3%B6zden-806319359_r-ile-titanic-veri-analizi-ve-g%C3%B6rselle%C5%9Ftirme-activity-7404227490140921856-ff5z?utm_source=share&utm_medium=member_desktop&rcm=ACoAAFk2xkYBSxTGin65zUoHF_zVU0Ju-Bb0ees)

---

## 🎥 Video Demo
**Projeyi çalışırken izleyin:** [https://youtu.be/V1D3Jio4L5g](https://youtu.be/V1D3Jio4L5g)

---

## 📊 Görsel Çıktı
Aşağıdaki ısı haritası (heatmap) R API tarafından dinamik olarak oluşturulmuştur. Bilet Sınıfı ile Hayatta Kalma Oranı arasındaki ilişkiyi net bir şekilde göstermektedir.

![Titanic Survival Heatmap](heatmap.png)

*(Not: 1. Sınıf yolcuların hayatta kalma oranı %63 iken, 3. Sınıf yolcuların hayatta kalma oranı sadece %24'tür.)*

---

## 📝 Proje Özeti
Bu proje, **R** ile geliştirilmiş otomatik bir veri analiz aracı prototipidir. Bir veri setini alıp, belirli araştırma sorularını yanıtlamak için profesyonel görselleştirmeler üreten bir sistem tasarlama ödev gereksinimlerini karşılamaktadır.

**Araştırma Sorusu:** "Titanic'te Bilet Sınıfına (Ticket Class) dayalı olarak hayatta kalma oranlarında anlamlı bir fark var mı?"

## 🛠 Kullanılan Teknolojiler
*   **Dil:** R
*   **API Çatısı:** Plumber (Sonuçları bir web uç noktası olarak sunmak için)
*   **Veri Manipülasyonu:** dplyr (Veri temizleme ve yüzdeleri hesaplamak için)
*   **Görselleştirme:** ggplot2 (Isı haritasını oluşturmak için)

## 📂 Proje Yapısı
*   `titanic_api.R`: Temel mantık. Ham Titanic verisini indirir, temizler, sınıfa göre hayatta kalma yüzdelerini hesaplar ve bir ısı haritası oluşturur.
*   `run_api.R`: Paket kurulumunu yöneten ve API sunucusunu başlatan yardımcı betik.
*   `run_project.bat`: R kurulumunu otomatik olarak bulan ve projeyi başlatan Windows toplu işlem dosyası.

## 🚀 Nasıl Çalıştırılır
1.  **Ön Koşul:** [R for Windows](https://cran.r-project.org/bin/windows/base/) uygulamasının yüklü olduğundan emin olun.
2.  **Başlatma:** `run_project.bat` dosyasına çift tıklayın veya terminalde çalıştırın:
    ```powershell
    .\run_project.bat
    ```
3.  **Sonuçları Görüntüleme:** Tarayıcınızı şu adrese açın:
    *   [http://127.0.0.1:8000/plot_survival_heatmap](http://127.0.0.1:8000/plot_survival_heatmap)

## 📈 Analiz Sonuçları
Oluşturulan ısı haritası, sosyo-ekonomik statü ile hayatta kalma arasında net bir ilişki olduğunu göstermektedir:
*   **1. Sınıf Yolcular:** Belirgin şekilde daha yüksek bir hayatta kalma oranına sahipti (~%63).
*   **3. Sınıf Yolcular:** Belirgin şekilde daha yüksek bir ölüm oranına sahipti (~%76).
