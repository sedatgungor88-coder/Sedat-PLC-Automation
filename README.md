# Sedat PLC Automation

**ChatGPT destekli Delta PLC mühendislik çalışma alanı.**

Bu depo, Delta PLC projelerini güvenli ve izlenebilir biçimde analiz etmek, program taslağı hazırlamak, ISPSoft proje dosyaları üzerinde çalışmak ve mühendislik adımlarını belgelemek için hazırlanıyor.

## Hedef donanım ve yazılım

- PLC ailesi: Delta AS serisi
- Hedef model: **AS228P-A**
- IDE: **ISPSoft** (sürüm, bilgisayardaki kurulumdan doğrulanacak)
- İlk örnek: Start/Stop mühürleme — Start X0, Stop X1 (NC), çıkış Y1
- Çalışma ilkesi: önce çevrimdışı analiz ve doğrulama; fiziksel PLC'ye yazma yalnızca açık kullanıcı onayı ve uygun emniyet prosedürüyle.

## İki ayrı katman

1. **Bu depo:** Sedat'ın proje ayarları, örnekleri, Windows kurulum yardımcıları ve çalışma dokümantasyonu.
2. **Motor:** [Delta PLC Agent](https://github.com/ufukefekaya-tr/delta-plc-agent) — MCP araçları ve ISPSoft/Delta dosya iş akışları. Bu upstream proje MIT lisanslıdır; kendi deposuna kopyalanmış değildir. Kurulum betiği ayrı bir çalışma klasörüne indirir.

Upstream belgelerinde AS228P ISPSoft 3011 kaynaklarını okuma/yeniden paketleme desteği belirtilir. Bu, her ISPSoft sürümünde derleme veya gerçek PLC üzerinde çalıştırmanın doğrulandığı anlamına gelmez. Gerçek donanım testi ayrıca yapılmalıdır.

## Windows 11 kurulumu

PowerShell'i açıp depoyu bilgisayarına klonla:

```powershell
git clone https://github.com/sedatgungor88-coder/Sedat-PLC-Automation.git
cd Sedat-PLC-Automation
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\setup_windows.ps1
```

Betik, Delta PLC Agent kaynak kodunu `deps\delta-plc-agent` altına alır, Python sanal ortamı oluşturur ve upstream kurulum aracını çalıştırır. ISPSoft'un kendisini kurmaz; lisanslı Delta yazılımı bilgisayarda ayrıca bulunmalıdır.

## ChatGPT / MCP bağlantısı

Kurulumdan sonra `config\mcp.example.json` dosyasındaki örnek yapılandırmayı ChatGPT Desktop veya kullandığın MCP istemcisinin desteklediği yapılandırma alanına göre düzenle. MCP sunucusu Windows bilgisayarında çalışır; yalnızca GitHub deposunun var olması ChatGPT'ye bilgisayarındaki ISPSoft'a otomatik erişim vermez.

## İlk mühendislik örneği

`examples\start_stop\README.md` dosyasında X0/X1/Y1 mühürleme örneği ve kontrol listesi bulunur. Adresler, gerçek makinenin I/O listesi ve elektrik projesiyle doğrulanmadan kullanılmamalıdır.

## Güvenlik sınırları

- İlk denemeler çevrimdışı ve PLC bağlantısı olmadan yapılır.
- Emniyet rölesi, acil stop, kapı switch'i gibi güvenlik fonksiyonları standart PLC mantığına bırakılmaz.
- Çıkışları zorlamak, PLC'ye program indirmek veya makineyi hareket ettirmek için ayrı ve açık onay gerekir.
- Her değişiklikten önce orijinal proje yedeklenir; model, firmware, ISPSoft sürümü ve I/O eşlemesi kaydedilir.

## Yol haritası

- [x] Kişisel GitHub deposu ve proje iskeleti
- [x] AS228P-A hedef profili ve ilk örnek dokümantasyonu
- [ ] Windows kurulumunun gerçek bilgisayarda doğrulanması
- [ ] ISPSoft proje dosyasının içe aktarılması ve çevrimdışı incelenmesi
- [ ] ChatGPT MCP istemcisinin yerel sunucuya bağlanması
- [ ] Gerçek ISPSoft derleme / read-back doğrulaması
