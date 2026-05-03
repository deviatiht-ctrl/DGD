-- All booking/reservation tables

-- SPA
CREATE TABLE dgd_spa_services (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text NOT NULL,
  category text NOT NULL,
  description text,
  duration_minutes integer NOT NULL,
  price numeric NOT NULL,
  image_url text,
  is_active boolean DEFAULT true,
  display_order integer DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE dgd_spa_reservations (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  booking_code text UNIQUE,
  user_id uuid REFERENCES auth.users(id),
  service_id uuid REFERENCES dgd_spa_services(id),
  service_name text,
  client_name text NOT NULL,
  client_email text NOT NULL,
  client_phone text,
  booking_date date NOT NULL,
  booking_time time NOT NULL,
  duration_minutes integer,
  price numeric,
  payment_method text,
  payment_status text DEFAULT 'pending',
  status text DEFAULT 'pending'
    CHECK (status IN ('pending','confirmed','cancelled','completed','no_show')),
  notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Restaurant
CREATE TABLE dgd_restaurant_menu (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text NOT NULL,
  category text NOT NULL,
  description text,
  price numeric NOT NULL,
  image_url text,
  is_vegetarian boolean DEFAULT false,
  is_vegan boolean DEFAULT false,
  is_available boolean DEFAULT true,
  is_special boolean DEFAULT false,
  display_order integer DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE dgd_restaurant_reservations (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  booking_code text UNIQUE,
  user_id uuid REFERENCES auth.users(id),
  client_name text NOT NULL,
  client_email text NOT NULL,
  client_phone text,
  party_size integer NOT NULL,
  booking_date date NOT NULL,
  booking_time time NOT NULL,
  special_requests text,
  status text DEFAULT 'pending'
    CHECK (status IN ('pending','confirmed','cancelled','completed','no_show')),
  notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Studio Enregistrement
CREATE TABLE dgd_studio_packages (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text NOT NULL,
  description text,
  duration_hours numeric NOT NULL,
  price numeric NOT NULL,
  inclusions text[],
  is_active boolean DEFAULT true,
  display_order integer DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE dgd_studio_engineers (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text NOT NULL,
  specialties text[],
  bio text,
  photo_url text,
  is_available boolean DEFAULT true,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE dgd_studio_reservations (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  booking_code text UNIQUE,
  user_id uuid REFERENCES auth.users(id),
  package_id uuid REFERENCES dgd_studio_packages(id),
  package_name text,
  engineer_id uuid REFERENCES dgd_studio_engineers(id),
  engineer_name text,
  client_name text NOT NULL,
  client_email text NOT NULL,
  client_phone text,
  booking_date date NOT NULL,
  start_time time NOT NULL,
  duration_hours numeric,
  total_price numeric,
  deposit_amount numeric,
  payment_method text,
  payment_status text DEFAULT 'pending',
  special_requirements text,
  status text DEFAULT 'pending'
    CHECK (status IN ('pending','confirmed','cancelled','completed')),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Studio Photo/Video
CREATE TABLE dgd_photo_packages (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text NOT NULL,
  session_type text NOT NULL,
  description text,
  duration_hours numeric NOT NULL,
  price numeric NOT NULL,
  deliverables text[],
  is_active boolean DEFAULT true,
  display_order integer DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE dgd_photo_reservations (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  booking_code text UNIQUE,
  user_id uuid REFERENCES auth.users(id),
  package_id uuid REFERENCES dgd_photo_packages(id),
  package_name text,
  client_name text NOT NULL,
  client_email text NOT NULL,
  client_phone text,
  booking_date date NOT NULL,
  start_time time NOT NULL,
  duration_hours numeric,
  total_price numeric,
  deposit_amount numeric,
  session_brief text,
  inspiration_refs text,
  payment_method text,
  payment_status text DEFAULT 'pending',
  status text DEFAULT 'pending'
    CHECK (status IN ('pending','confirmed','cancelled','completed')),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Événementiel
CREATE TABLE dgd_evenementiel_services (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text NOT NULL,
  category text NOT NULL,
  description text,
  image_url text,
  base_price numeric,
  is_active boolean DEFAULT true,
  display_order integer DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE dgd_evenementiel_demandes (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  reference_code text UNIQUE,
  client_name text NOT NULL,
  client_email text NOT NULL,
  client_phone text,
  event_type text NOT NULL,
  event_date date,
  event_time time,
  guest_count integer,
  has_venue boolean DEFAULT false,
  venue_address text,
  budget_range text,
  services_needed text[],
  description text,
  status text DEFAULT 'new'
    CHECK (status IN ('new','reviewing','quoted','confirmed','cancelled')),
  admin_notes text,
  quoted_price numeric,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Auto booking codes
CREATE OR REPLACE FUNCTION dgd_gen_booking_code(prefix text)
RETURNS text AS $$
BEGIN
  RETURN prefix || '-' || TO_CHAR(NOW(),'MMDD') || '-' || UPPER(LEFT(gen_random_uuid()::text, 6));
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION dgd_set_spa_code() RETURNS TRIGGER AS $$
BEGIN IF NEW.booking_code IS NULL THEN NEW.booking_code := dgd_gen_booking_code('SPA'); END IF; RETURN NEW; END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER trg_spa_code BEFORE INSERT ON dgd_spa_reservations FOR EACH ROW EXECUTE FUNCTION dgd_set_spa_code();

CREATE OR REPLACE FUNCTION dgd_set_resto_code() RETURNS TRIGGER AS $$
BEGIN IF NEW.booking_code IS NULL THEN NEW.booking_code := dgd_gen_booking_code('RST'); END IF; RETURN NEW; END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER trg_resto_code BEFORE INSERT ON dgd_restaurant_reservations FOR EACH ROW EXECUTE FUNCTION dgd_set_resto_code();

CREATE OR REPLACE FUNCTION dgd_set_studio_code() RETURNS TRIGGER AS $$
BEGIN IF NEW.booking_code IS NULL THEN NEW.booking_code := dgd_gen_booking_code('STD'); END IF; RETURN NEW; END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER trg_studio_code BEFORE INSERT ON dgd_studio_reservations FOR EACH ROW EXECUTE FUNCTION dgd_set_studio_code();

CREATE OR REPLACE FUNCTION dgd_set_photo_code() RETURNS TRIGGER AS $$
BEGIN IF NEW.booking_code IS NULL THEN NEW.booking_code := dgd_gen_booking_code('PHT'); END IF; RETURN NEW; END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER trg_photo_code BEFORE INSERT ON dgd_photo_reservations FOR EACH ROW EXECUTE FUNCTION dgd_set_photo_code();

CREATE OR REPLACE FUNCTION dgd_set_event_code() RETURNS TRIGGER AS $$
BEGIN IF NEW.reference_code IS NULL THEN NEW.reference_code := dgd_gen_booking_code('EVT'); END IF; RETURN NEW; END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER trg_event_code BEFORE INSERT ON dgd_evenementiel_demandes FOR EACH ROW EXECUTE FUNCTION dgd_set_event_code();
