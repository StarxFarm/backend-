# SmartCheck Backend — Setup

Singkat: backend ini menggunakan MySQL dan `mysql2` pool (`db.js`). Berikut langkah cepat untuk menjalankan lokal.

- **1. Install dependensi**

```bash
npm install
```

- **2. Siapkan environment**

Copy file contoh `.env.example` ke `.env` dan sesuaikan kredensial MySQL:

```
DB_HOST=localhost
DB_USER=root
DB_PASS=
DB_NAME=smartcheck
PORT=5000
JWT_SECRET=change_this_secret
```

- **3. Buat database dan tabel**

Jalankan file `schema.sql` untuk membuat database dan tabel yang diperlukan:

```bash
# Jika belum membuat database secara manual
mysql -u root -p < schema.sql

# Atau masuk ke mysql lalu source
mysql -u root -p
USE smartcheck;
SOURCE schema.sql;
```

- **4. Jalankan server**

```bash
npm run dev    # pakai nodemon
# atau
npm start
```

- **5. Buat admin user**

Setelah DB siap, jalankan script berikut untuk membuat user admin default:

```bash
npm run create-admin
```

File penting:
- `db.js` — koneksi MySQL pool
- `server.js` — API endpoints
- `create-admin.js` — helper untuk menambahkan admin default

Jika ingin saya jalankan pembuatan database atau mengeksekusi `create-admin` sekarang, beri tahu saya dan saya jalankan perintah lokal di terminal Anda.
