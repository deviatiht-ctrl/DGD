-- Storage buckets for DGD Group

INSERT INTO storage.buckets (id, name, public) VALUES
  ('dgd-boutique', 'dgd-boutique', true),
  ('dgd-cosmetiques', 'dgd-cosmetiques', true),
  ('dgd-spa', 'dgd-spa', true),
  ('dgd-restaurant', 'dgd-restaurant', true),
  ('dgd-studio', 'dgd-studio', true),
  ('dgd-photo-studio', 'dgd-photo-studio', true),
  ('dgd-evenementiel', 'dgd-evenementiel', true),
  ('dgd-hub', 'dgd-hub', true);

-- Public read + admin write for all buckets
DO $$
DECLARE buckets text[] := ARRAY['dgd-boutique','dgd-cosmetiques','dgd-spa','dgd-restaurant','dgd-studio','dgd-photo-studio','dgd-evenementiel','dgd-hub'];
  b text;
BEGIN
  FOREACH b IN ARRAY buckets LOOP
    EXECUTE format('CREATE POLICY "%s_read" ON storage.objects FOR SELECT USING (bucket_id = %L)', b, b);
    EXECUTE format('CREATE POLICY "%s_admin_write" ON storage.objects FOR INSERT WITH CHECK (bucket_id = %L AND is_dgd_admin())', b, b);
    EXECUTE format('CREATE POLICY "%s_admin_delete" ON storage.objects FOR DELETE USING (bucket_id = %L AND is_dgd_admin())', b, b);
  END LOOP;
END $$;
