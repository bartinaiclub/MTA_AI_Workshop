# MTA_AI_Workshop

**Milli Teknoloji Atölyesi** kapsamında verilecek **Python ve Yapay Zeka Atölyesi** için oluşturulmuş resmi ders ve uygulama deposudur.

Bu depo; Python temelleri, veri bilimi, veri görselleştirme ve makine öğrenmesi uygulamaları için hızlı, tekrarlanabilir ve tek komutla kurulabilen bir geliştirme ortamı sunar.

---

## 📁 Dizin Yapısı

```text
MTA_AI_Workshop/
├── .gitattributes              # İşletim sistemleri arası satır sonu (LF/CRLF) standardı
├── .gitignore                  # Python, Jupyter, IDE ve sistem dosyaları için dışlama kuralları
├── .python-version             # Sabitlenmiş Python sürümü (3.12)
├── LICENSE                     # MIT Lisansı
├── README.md                   # Atölye rehberi ve kurulum talimatları
├── pyproject.toml              # Proje yapılandırması ve kütüphane bağımlılıkları
├── setup.cmd                   # Windows için tek tık otomatik kurulum betiği
├── setup.sh                    # macOS/Linux için otomatik kurulum betiği
├── uv.lock                     # Birebir aynı paket sürümlerini kuran kilit dosyası
├── notebooks/                  # Ders ve uygulama defterleri (.ipynb)
│   ├── 00_kodlamaya_giris.ipynb        # Kodlamaya giriş, neden Python ve ilk fonksiyon
│   ├── 00_kurulum_testi.ipynb          # Ortam doğrulama defteri
│   ├── 01_hafta_python_temelleri.ipynb # 1. Hafta: Değişkenlerden sınıflara Python temelleri
│   ├── 02_python_giris.ipynb           # Python'a Giriş (slaytla birebir eşli)
│   └── 03_scikit_learn_ml.ipynb        # Scikit-Learn ile ML Algoritmaları (slaytla birebir eşli)
├── slides/                     # LaTeX Beamer sunum taslakları (.tex / .pdf)
│   ├── 00_kodlamaya_giris.tex          # Kodlamaya giriş ve neden Python (TikZ diyagramlı)
│   ├── 00_uv_ve_vscode.tex             # uv ve VS Code ile modern Python ortamı rehberi
│   ├── 01_yapay_zekaya_giris.tex       # Yapay zekaya giriş (nöron, perseptron, AI kışı, MLP, ANN)
│   ├── 02_python_giris.tex             # Python'a Giriş
│   ├── 03_scikit_learn_ml.tex          # Scikit-Learn ile ML Algoritmaları
│   └── slide_structure.tex             # 1. Hafta sunum şablonu
├── src/                        # Ortak Python modülleri ve yardımcı betikler
└── data/                       # Atölyede kullanılacak örnek veri setleri
```

---

## 🚀 Hızlı Kurulum (`uv`)

Bu projede paket ve sanal ortam yönetimi için modern ve ultra hızlı Python paket yöneticisi [**uv**](https://docs.astral.sh/uv/) kullanılmaktadır. `uv`, doğru Python sürümünü ve tüm kütüphaneleri saniyeler içinde otomatik olarak kurar.

### 1. Depoyu Klonlayın

```bash
git clone https://github.com/<kullanici-adi>/MTA_AI_Workshop.git
cd MTA_AI_Workshop
```

### 2. Tek Adımda Otomatik Kurulum (Önerilen)

* **Windows:** Proje klasöründeki `setup.cmd` dosyasına çift tıklayın (veya terminalde `.\setup.cmd` çalıştırın).
* **macOS / Linux:** Terminalde aşağıdaki komutu çalıştırın:
  ```bash
  chmod +x setup.sh && ./setup.sh
  ```

Bu betikler `uv` kurulu değilse otomatik olarak kurar ve ardından `uv sync` ile Python `3.12` ortamını ve tüm kütüphaneleri hazırlar.

### 3. Manuel Kurulum (Alternatif)

Betik kullanmak istemiyorsanız aynı adımları doğrudan terminalden de yapabilirsiniz:

**`uv` Kurulumu (Sadece İlk Sefer):**
* **Windows (PowerShell):**
  ```powershell
  powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
  ```
* **macOS / Linux:**
  ```bash
  curl -LsSf https://astral.sh/uv/install.sh | sh
  ```

> Kurulumdan sonra terminal penceresini kapatıp yeniden açmanız gerekebilir.

**Ortamı ve Kütüphaneleri Kurun:**
```bash
uv sync
```

Bu tek komut; Python `3.12` sürümünü, `.venv` sanal ortamını ve `uv.lock` dosyasında kilitlenmiş tüm veri bilimi / makine öğrenmesi kütüphanelerini otomatik olarak kurar.

> **İsteğe Bağlı (Derin Öğrenme / PyTorch):** İlerleyen derslerde PyTorch gerektiğinde aşağıdaki komutu çalıştırabilirsiniz:
> ```bash
> uv sync --extra dl
> ```

### 4. JupyterLab'i Başlatın

```bash
uv run jupyter lab
```

Açılan tarayıcı penceresinden `notebooks/00_kurulum_testi.ipynb` dosyasını çalıştırarak kurulumunuzu doğrulayabilirsiniz.

---

## 📦 Dahil Edilen Temel Kütüphaneler

| Kategori | Paketler | Kullanım Amacı |
| :--- | :--- | :--- |
| **Sayısal & Veri Bilimi** | `numpy`, `pandas`, `scipy` | Vektör/matris işlemleri, tablo analizi, bilimsel hesaplama |
| **Makine Öğrenmesi** | `scikit-learn` | Sınıflandırma, regresyon, kümeleme ve model değerlendirme |
| **Görselleştirme** | `matplotlib`, `seaborn`, `plotly` | İstatistiksel ve etkileşimli grafikler |
| **Etkileşimli Ortam** | `jupyterlab`, `ipykernel`, `ipywidgets` | Ders defterleri ve etkileşimli deneyler |
| **Yardımcı Araçlar** | `pillow`, `tqdm`, `requests` | Görüntü işleme, ilerleme çubuğu, HTTP istekleri |
| **Derin Öğrenme (`--extra dl`)** | `torch`, `torchvision` | Yapay sinir ağları (isteğe bağlı) |

---

## 🛠️ Sık Kullanılan Komutlar

* **Python dosyası çalıştırma:** `uv run python src/ornek.py`
* **Yeni paket ekleme:** `uv add <paket-adi>`
* **Kod kalitesi kontrolü (Ruff):** `uv run ruff check .`

---

## ⚖️ Lisans

Bu proje **MIT Lisansı** altında lisanslanmıştır. Ayrıntılar için [LICENSE](LICENSE) dosyasına bakabilirsiniz.
