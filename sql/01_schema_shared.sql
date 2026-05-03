-- Shared tables for DGD Group platform

CREATE TABLE dgd_settings (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  group_name text DEFAULT 'DGD Group',
  tagline text DEFAULT 'Deep Global Development',
  logo_url text,
  address text,
  contact_email text,
  phone text,
  facebook_url text,
  instagram_url text,
  moncash_number text,
  natcash_number text,
  stripe_publishable_key text,
  paypal_client_id text,
  bank_name text,
  bank_account text,
  bank_owner text,
  -- Hub images per service
  hub_boutique_image text,
  hub_spa_image text,
  hub_restaurant_image text,
  hub_studio_enr_image text,
  hub_cosmetiques_image text,
  hub_evenementiel_image text,
  hub_studio_photo_image text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);
INSERT INTO dgd_settings (group_name) VALUES ('DGD Group');

CREATE TABLE dgd_admins (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  email text UNIQUE NOT NULL,
  services text[] DEFAULT ARRAY['all'], -- 'all' or specific: 'boutique','spa', etc.
  created_at timestamptz DEFAULT now()
);

CREATE TABLE dgd_clients (
  id uuid REFERENCES auth.users(id) PRIMARY KEY,
  full_name text,
  email text,
  phone text,
  address text,
  city text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Cart (shared between boutique + cosmetiques)
CREATE TABLE dgd_cart (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE,
  product_id uuid,
  product_type text CHECK (product_type IN ('boutique','cosmetiques')),
  product_name text,
  product_price numeric,
  quantity integer DEFAULT 1,
  size text,
  color text,
  image_url text,
  created_at timestamptz DEFAULT now(),
  UNIQUE(user_id, product_id, size, color)
);

CREATE OR REPLACE FUNCTION dgd_update_updated_at()
RETURNS TRIGGER AS $$
BEGIN NEW.updated_at = now(); RETURN NEW; END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_dgd_settings BEFORE UPDATE ON dgd_settings
  FOR EACH ROW EXECUTE FUNCTION dgd_update_updated_at();
