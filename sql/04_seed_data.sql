INSERT INTO public.stations (nomor_pc, kategori, tarif_per_hour, status, spesifikasi)
VALUES
    ('PC-01', 'Reguler', 5000, 'available', 'Intel i5, RTX 3050, 16GB RAM, 144Hz'),
    ('PC-02', 'Reguler', 5000, 'occupied', 'Intel i5, RTX 3050, 16GB RAM, 144Hz'),
    ('VIP-01', 'VIP', 10000, 'available', 'Ryzen 7, RTX 4060, 32GB RAM, 240Hz')
ON CONFLICT (nomor_pc) DO NOTHING;

INSERT INTO public.pakets (nama_paket, durasi_jam, harga, deskripsi)
VALUES
    ('Paket 1 Jam', 1, 5000, 'Akses reguler 1 jam'),
    ('Paket 3 Jam', 3, 12000, 'Hemat Rp 3.000 untuk 3 jam'),
    ('Paket Malam', 6, 20000, 'Berlaku pukul 22.00 - 04.00')
ON CONFLICT DO NOTHING;