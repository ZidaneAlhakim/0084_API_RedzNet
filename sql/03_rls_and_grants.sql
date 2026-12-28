ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.stations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pakets ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.bookings ENABLE ROW LEVEL SECURITY;

GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT SELECT ON public.stations, public.pakets TO anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.users, public.stations, public.pakets, public.bookings TO authenticated;

DROP POLICY IF EXISTS "Allow authenticated read users" ON public.users;
DROP POLICY IF EXISTS "Allow authenticated insert users" ON public.users;
DROP POLICY IF EXISTS "Allow authenticated update users" ON public.users;
DROP POLICY IF EXISTS "Allow authenticated delete users" ON public.users;
DROP POLICY IF EXISTS "Allow read stations" ON public.stations;
DROP POLICY IF EXISTS "Allow write stations" ON public.stations;
DROP POLICY IF EXISTS "Allow read pakets" ON public.pakets;
DROP POLICY IF EXISTS "Allow write pakets" ON public.pakets;
DROP POLICY IF EXISTS "Allow authenticated bookings" ON public.bookings;

CREATE POLICY "Allow authenticated read users" ON public.users FOR SELECT TO authenticated USING (true);
CREATE POLICY "Allow authenticated insert users" ON public.users FOR INSERT TO authenticated WITH CHECK (true);
CREATE POLICY "Allow authenticated update users" ON public.users FOR UPDATE TO authenticated USING (true);
CREATE POLICY "Allow authenticated delete users" ON public.users FOR DELETE TO authenticated USING (true);

CREATE POLICY "Allow read stations" ON public.stations FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "Allow write stations" ON public.stations FOR ALL TO authenticated USING (true) WITH CHECK (true);

CREATE POLICY "Allow read pakets" ON public.pakets FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY "Allow write pakets" ON public.pakets FOR ALL TO authenticated USING (true) WITH CHECK (true);

CREATE POLICY "Allow authenticated bookings" ON public.bookings FOR ALL TO authenticated USING (true) WITH CHECK (true);