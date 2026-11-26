# NULL Deneyi

## Deney 1
Tahminim: COUNT(*) ile COUNT(phone) aynı sayıyı verir (8), çünkü ikisi de satırları sayar.
Sonuç: COUNT(*) = 8, COUNT(phone) = 5.
Yorum: Tahminim tutmadı. COUNT(*) bütün satırları sayar, COUNT(phone) ise NULL olanları atlar. Mehmet Kaya, Can Arslan ve Selin Öztürk'ün telefonu boş (NULL) olduğu için sonuç 8 değil 5 çıktı.

## Deney 2
Tahminim: AVG(age) ile SUM(age) / COUNT(*) aynı sonucu verir, çünkü ikisi de yaşların ortalamasını hesaplar.
Sonuç: AVG(age) = 20.8333333333333333, SUM(age) / COUNT(*) = 15.
Yorum: Tahminim tutmadı. Yaşı boş (NULL) olan 2 müşteri var (Elif Yıldız ve Can Arslan). AVG bunları atlayıp 125 toplam yaşı 6 kişiye böler (yaklaşık 20.83). SUM(age) / COUNT(*) ise 125'i NULL'lar dahil 8 satıra böler ve iki tam sayı bölündüğü için 15.625 yerine 15 verir. NULL sıfır değildir, "bilinmiyor" demektir; AVG onu hesaba katmaz.