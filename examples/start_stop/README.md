# Start/Stop mühürleme örneği

**Amaç:** X0 Start butonuyla Y1 çıkışını devreye almak; X1 Stop (NC saha kontağı) açıldığında çıkışı bırakmak.

## I/O varsayımı

| Adres | İşlev | Varsayım |
|---|---|---|
| X0 | Start | NO buton; basılınca PLC girişi ON |
| X1 | Stop | NC saha kontağı; normal durumda PLC girişi ON, basılınca OFF |
| Y1 | Çıkış | Örnek yük komutu |

## Mantık

- Stop girişi X1 sağlıklı (ON) olmalı.
- Start X0 veya mevcut mühürleme biti ON ise Y1 enerjilenir.
- Stop devresi açılırsa mühürleme düşer.
- Güç kesintisi ve PLC RUN/STOP davranışı ayrıca değerlendirilir.

Kavramsal Boolean ifade:

`Y1_next = X1 AND (X0 OR Y1)`

Bu ifade yalnızca temel mühürleme örneğidir. Gerçek makinede çıkışın güvenli başlangıç durumu, hata reseti, termik/koruma kontakları, otomatik çalışma kilitleri ve güvenlik devreleri ayrıca tasarlanmalıdır.

## Kontrol listesi

1. X0 ve X1'in gerçek giriş adreslerini elektrik projesinden doğrula.
2. X1 NC saha kontağının kablo kopmasında OFF olmasını doğrula.
3. Y1'in hangi kontaktör/valfi sürdüğünü ve ara röle ihtiyacını doğrula.
4. Önce ISPSoft simülasyonu veya çevrimdışı kontrol yap.
5. Makine üzerinde test gerekiyorsa enerji izolasyonu, risk değerlendirmesi ve yetkili personel prosedürlerini uygula.

Bu doküman tek başına makineye yüklenebilir bir ISPSoft `.isp` projesi değildir.
