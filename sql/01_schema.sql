CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE IF NOT EXISTS public.users (
    id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    nama text NOT NULL,
    email text NOT NULL UNIQUE,
    role text NOT NULL DEFAULT 'user' CHECK (role IN ('admin', 'user')),
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.stations (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    nomor_pc text NOT NULL UNIQUE,
    kategori text NOT NULL,
    tarif_per_hour double precision NOT NULL,
    status text NOT NULL DEFAULT 'available' CHECK (status IN ('available', 'occupied', 'maintenance')),
    spesifikasi text NOT NULL
);

CREATE TABLE IF NOT EXISTS public.pakets (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    nama_paket text NOT NULL,
    durasi_jam integer NOT NULL,
    harga double precision NOT NULL,
    deskripsi text
);

CREATE TABLE IF NOT EXISTS public.bookings (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
    station_id uuid NOT NULL REFERENCES public.stations(id) ON DELETE RESTRICT,
    paket_id uuid NOT NULL REFERENCES public.pakets(id) ON DELETE RESTRICT,
    jadwal_waktu timestamptz NOT NULL,
    durasi_jam integer NOT NULL,
    total_biaya double precision NOT NULL,
    status_booking text NOT NULL DEFAULT 'pending' CHECK (status_booking IN ('pending', 'confirmed', 'cancelled')),
    bukti_reservasi_path text
);