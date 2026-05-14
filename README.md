## Struktur Folder
 
```
lib/
├── api/
│   └── api_service.dart        # HTTP request ke DummyJSON API
├── models/
│   ├── product.dart            # Model untuk list produk
│   ├── product_detail.dart     # Model untuk detail produk
│   ├── cart_hive.dart          # Model Hive untuk item keranjang
│   └── cart_hive.g.dart        # Generated adapter Hive
├── service/
│   ├── auth_service.dart       # Login, logout, session (SharedPreferences)
│   └── cart_service.dart       # CRUD keranjang per user (Hive)
├── views/
│   ├── login_page.dart         # Halaman login
│   ├── main_page.dart          # Bottom navigation (Home & Profile)
│   ├── home_page.dart          # Daftar produk + AppBar
│   ├── details_page.dart       # Detail produk + Add to Cart
│   ├── cart_page.dart          # Keranjang belanja per user
│   └── profile_page.dart       # Info user + tombol logout
└── main.dart                   # Entry point, init Hive, cek auto-login
```