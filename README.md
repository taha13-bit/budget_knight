# ⚔️ Budget Knight

**Bütçe yönetimini oyuna çeviren Flutter uygulaması.**

Budget Knight'ta aylık bütçen şövalyenin canıdır. Her harcama karaktere hasar verir; bütçenin altında kalarak altın kazanır, markette zırh ve kılıç alıp karakterini kuşandırırsın.

## 🎮 Nasıl Oynanır?

| Oyun | Gerçek Hayat |
|------|--------------|
| ❤️ Can | Aylık bütçeden kalan para |
| 🗡️ Hasar | Yapılan her harcama (bütçenin yüzdesi olarak) |
| 🪙 Altın | Günlük harcama limitinin altında kalınca kazanılır (her 100 ₺ tasarruf = 1 altın) |
| 🛡️ Ekipman | Markette altınla satın alınan zırh ve kılıçlar |
| 💀 Ölüm | Bütçenin tamamen bitmesi |

Can barı bütçenin %50'sinin üstünde **yeşil**, %20–50 arasında **sarı**, %20'nin altında **kırmızı** görünür.

## ✨ Özellikler

- **Ana ekran:** Karakter, can barı, altın ve son harcamalar
- **Harcama girişi:** Başlık, tutar ve kategori (Yemek, Ulaşım, Eğlence, Diğer)
- **Harcama detayı:** Her harcamanın bütçeye verdiği "hasar" oranı
- **Bütçe ekranı:** Aylık bütçeyi belirleme ve güncelleme
- **İstatistikler:** Kategorilere göre harcama dağılımı
- **Market:** Firebase'den canlı gelen ürünleri altınla satın alma ve kuşanma
- **Açık / koyu tema:** Tercih uygulama kapansa da korunur

## 🛠️ Kullanılan Teknolojiler

| Teknoloji | Kullanım Amacı |
|-----------|----------------|
| **Flutter / Dart** | Uygulama (Material 3) |
| **Provider** | State yönetimi |
| **SQLite** (`sqflite`) | Profil ve harcamaların yerel olarak saklanması |
| **SharedPreferences** | Tema, bütçe, altın ve envanter |
| **Firebase Firestore** | Market ürünleri ve canlı düzenlenebilen uygulama adı |
| **Supabase Storage** | Oyun görselleri (zırh, kılıç, kalkan) |

## 📁 Proje Yapısı

```
lib/
├── main.dart              # Firebase, Supabase ve SQLite başlatma
├── durum/                 # State (OyunDurumu, TemaDurumu)
├── ekranlar/              # Ana ekran, bütçe, harcama girişi, detay, istatistik, market
├── modeller/              # Harcama, karakter, market ürünü, profil modelleri
├── servisler/             # Firebase, Supabase, SQLite, SharedPreferences servisleri
└── widgetlar/             # Ortak bileşenler (AppBar, Drawer, BottomNavBar, kartlar)
```

## 🚀 Çalıştırma

```bash
git clone https://github.com/taha13-bit/budget_knight.git
cd budget_knight
cp lib/gizli_ayarlar.example.dart lib/gizli_ayarlar.dart   # Supabase bilgilerini yaz
cp lib/firebase_options.example.dart lib/firebase_options.dart   # ya da: flutterfire configure
flutter pub get
flutter run
```

Firebase veya Supabase yapılandırılmamışsa uygulama yine açılır; market ürünleri ve görseller boş görünür, harcama takibi yerel olarak çalışmaya devam eder.

## 👤 Geliştirici

**Taha Can Yöney** — İstanbul Sabahattin Zaim Üniversitesi, Bilgisayar Mühendisliği

---

Icons by [game-icons.net](https://game-icons.net), CC BY 3.0
