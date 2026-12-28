# 0084_API_RedzNet — Backend Supabase (PostgreSQL & REST API)

Dokumentasi skema basis data PostgreSQL, trigger autentikasi, hak akses Row Level Security (RLS), serta daftar endpoint REST API (PostgREST) untuk aplikasi mobile Android **`0084_RedzNet`**.

## Daftar Tabel
- `public.users` — Profil dan peran (`admin` / `user`) yang tersinkronisasi dari `auth.users`.
- `public.stations` — Data unit PC iCafe (`available`, `occupied`, `maintenance`).
- `public.pakets` — Katalog paket layanan dan tarif.
- `public.bookings` — Transaksi reservasi (`pending`, `confirmed`, `cancelled`).

## Endpoint REST API Utama
- `POST /auth/v1/signup` — Registrasi akun baru
- `POST /auth/v1/token?grant_type=password` — Login (JWT Access & Refresh Token)
- `POST /auth/v1/token?grant_type=refresh_token` — Perbarui Access Token
- `GET/POST/PATCH/DELETE /rest/v1/users`
- `GET/POST/PATCH/DELETE /rest/v1/stations`
- `GET/POST/PATCH/DELETE /rest/v1/pakets`
- `GET/POST/PATCH/DELETE /rest/v1/bookings`

## Cara Setup di Supabase
Jalankan skrip pada folder `sql/` secara berurutan di **SQL Editor** Supabase:
1. `sql/01_schema.sql`
2. `sql/02_auth_trigger.sql`
3. `sql/03_rls_and_grants.sql`
4. `sql/04_seed_data.sql`

> **Catatan Keamanan:** Repositori ini tidak menyimpan `SUPABASE_ANON_KEY` maupun `SERVICE_ROLE_KEY`. Kredensial disimpan lokal di `local.properties` pada aplikasi Android.