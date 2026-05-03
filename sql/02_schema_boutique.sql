-- Fashion boutique + cosmetics products + orders

CREATE TABLE dgd_boutique_products (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text NOT NULL,
  category text NOT NULL,
  description text,
  price numeric NOT NULL,
  sale_price numeric,
  stock integer DEFAULT 0,
  sizes text[],
  colors jsonb,
  images text[],
  is_active boolean DEFAULT true,
  is_featured boolean DEFAULT false,
  display_order integer DEFAULT 0,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

CREATE TABLE dgd_cosmetiques_products (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  name text NOT NULL,
  category text NOT NULL,
  description text,
  ingredients text,
  usage_instructions text,
  price numeric NOT NULL,
  sale_price numeric,
  stock integer DEFAULT 0,
  volume_weight text,
  images text[],
  is_active boolean DEFAULT true,
  is_featured boolean DEFAULT false,
  display_order integer DEFAULT 0,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

CREATE TABLE dgd_orders (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  order_number text UNIQUE,
  user_id uuid REFERENCES auth.users(id),
  order_source text DEFAULT 'boutique' CHECK (order_source IN ('boutique','cosmetiques','mixed')),
  customer_name text NOT NULL,
  customer_email text NOT NULL,
  customer_phone text,
  delivery_address text,
  delivery_city text,
  notes text,
  items jsonb NOT NULL,
  subtotal numeric NOT NULL,
  shipping_fee numeric DEFAULT 0,
  discount numeric DEFAULT 0,
  total numeric NOT NULL,
  payment_method text NOT NULL,
  payment_status text DEFAULT 'pending',
  order_status text DEFAULT 'pending'
    CHECK (order_status IN ('pending','confirmed','processing','shipped','delivered','cancelled')),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

CREATE OR REPLACE FUNCTION dgd_gen_order_number()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.order_number IS NULL THEN
    NEW.order_number := 'DGD-' || TO_CHAR(NOW(),'YYMMDD') || '-' || UPPER(LEFT(gen_random_uuid()::text, 6));
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_dgd_order_number BEFORE INSERT ON dgd_orders
  FOR EACH ROW EXECUTE FUNCTION dgd_gen_order_number();

CREATE TRIGGER trg_dgd_boutique_updated BEFORE UPDATE ON dgd_boutique_products
  FOR EACH ROW EXECUTE FUNCTION dgd_update_updated_at();
CREATE TRIGGER trg_dgd_orders_updated BEFORE UPDATE ON dgd_orders
  FOR EACH ROW EXECUTE FUNCTION dgd_update_updated_at();
