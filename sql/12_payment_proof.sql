-- ============================================================
-- DGD Group — Payment Proof Storage + Schema (File 12)
-- Adds private bucket for payment proof uploads +
-- payment_proof_url column on all transactional tables.
-- Run AFTER files 01–11.
-- ============================================================

-- ─── Storage bucket (PRIVATE) ────────────────────────────────
-- Not public: only the owner and admins can access proofs.
INSERT INTO storage.buckets (id, name, public)
VALUES ('dgd-payment-proofs', 'dgd-payment-proofs', false);

-- RLS policies for payment-proofs bucket
-- 1. Authenticated user can upload their own proof
CREATE POLICY "payment_proofs_owner_insert"
  ON storage.objects FOR INSERT
  WITH CHECK (
    bucket_id = 'dgd-payment-proofs'
    AND auth.role() = 'authenticated'
  );

-- 2. Owner can read their own proof (path starts with their user id)
CREATE POLICY "payment_proofs_owner_select"
  ON storage.objects FOR SELECT
  USING (
    bucket_id = 'dgd-payment-proofs'
    AND (
      (storage.foldername(name))[1] = auth.uid()::text
      OR is_dgd_admin()
    )
  );

-- 3. Only admin can delete proofs
CREATE POLICY "payment_proofs_admin_delete"
  ON storage.objects FOR DELETE
  USING (
    bucket_id = 'dgd-payment-proofs'
    AND is_dgd_admin()
  );

-- ─── Add payment_proof_url to all transactional tables ───────

-- Boutique orders
ALTER TABLE dgd_orders
  ADD COLUMN IF NOT EXISTS payment_proof_url text;

-- SPA reservations
ALTER TABLE dgd_spa_reservations
  ADD COLUMN IF NOT EXISTS payment_proof_url text;

-- Studio Enregistrement reservations
ALTER TABLE dgd_studio_reservations
  ADD COLUMN IF NOT EXISTS payment_proof_url text;

-- Studio Photo reservations
ALTER TABLE dgd_photo_reservations
  ADD COLUMN IF NOT EXISTS payment_proof_url text;

-- Événementiel demandes (no payment yet, but add for when deposit is collected)
ALTER TABLE dgd_evenementiel_demandes
  ADD COLUMN IF NOT EXISTS payment_method text,
  ADD COLUMN IF NOT EXISTS payment_status text DEFAULT 'pending',
  ADD COLUMN IF NOT EXISTS deposit_amount numeric,
  ADD COLUMN IF NOT EXISTS payment_proof_url text;

-- ─── RLS: owners can update their own proof_url ──────────────

-- SPA
CREATE POLICY "spa_res_owner_update_proof"
  ON dgd_spa_reservations FOR UPDATE
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());

-- Studio
CREATE POLICY "studio_res_owner_update_proof"
  ON dgd_studio_reservations FOR UPDATE
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());

-- Photo
CREATE POLICY "photo_res_owner_update_proof"
  ON dgd_photo_reservations FOR UPDATE
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());

-- Orders
CREATE POLICY "orders_owner_update_proof"
  ON dgd_orders FOR UPDATE
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());
