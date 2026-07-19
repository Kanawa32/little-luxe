-- ============================================================
-- Little Luxe - Supabase Database Schema
-- Run this in Supabase SQL Editor
-- ============================================================

-- 1. SITE INFO TABLE (single row config)
CREATE TABLE IF NOT EXISTS site_info (
    id SERIAL PRIMARY KEY,
    brand_name TEXT NOT NULL DEFAULT 'Little Luxe',
    tagline TEXT NOT NULL DEFAULT 'Where Little Style Shines.',
    phone TEXT NOT NULL DEFAULT '07037042283',
    whatsapp TEXT NOT NULL DEFAULT '07037042283',
    concept_text TEXT,
    footer_text TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. FEATURES TABLE
CREATE TABLE IF NOT EXISTS features (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    icon TEXT,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. PRODUCTS TABLE
CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT NOT NULL,
    icon TEXT,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================
-- INSERT DATA
-- ============================================================

-- Insert site info
INSERT INTO site_info (id, brand_name, tagline, phone, whatsapp, concept_text, footer_text)
VALUES (
    1,
    'Little Luxe',
    'Where Little Style Shines.',
    '07037042283',
    '07037042283',
    'At Little Luxe, we believe every child deserves to look and feel special. We create stylish, comfortable and high-quality ready-to-wear outfits and adorable turbans that bring out the beauty, confidence and uniqueness in every little one. Made with love, designed for memories.',
    'CUTE OUTFITS. ADORABLE TURBANS. PRECIOUS MEMORIES.'
)
ON CONFLICT (id) DO UPDATE SET
    brand_name = EXCLUDED.brand_name,
    tagline = EXCLUDED.tagline,
    phone = EXCLUDED.phone,
    whatsapp = EXCLUDED.whatsapp,
    concept_text = EXCLUDED.concept_text,
    footer_text = EXCLUDED.footer_text,
    updated_at = NOW();

-- Insert features
INSERT INTO features (id, title, description, icon, display_order) VALUES
(1, 'Stylish', 'Trendy designs that make little ones shine.', 'dress', 1),
(2, 'Adorable Turbans', 'Soft, stretchable & gentle for all-day comfort.', 'turban', 2),
(3, 'Comfort First', 'Premium fabrics that are soft, safe & child-friendly.', 'heart', 3),
(4, 'Quality You Trust', 'Carefully made with attention to every detail.', 'shield', 4),
(5, 'Made With Love', 'Every piece is made to create beautiful little memories.', 'gift', 5)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    description = EXCLUDED.description,
    icon = EXCLUDED.icon,
    display_order = EXCLUDED.display_order,
    updated_at = NOW();

-- Insert products
INSERT INTO products (id, name, description, icon, display_order) VALUES
(1, 'Kids Ready to Wear', 'Stylish outfits for every occasion.', 'dress', 1),
(2, 'Cute Turbans', 'Adorable headwear for your little ones.', 'turban', 2)
ON CONFLICT (id) DO UPDATE SET
    name = EXCLUDED.name,
    description = EXCLUDED.description,
    icon = EXCLUDED.icon,
    display_order = EXCLUDED.display_order,
    updated_at = NOW();

-- ============================================================
-- ENABLE ROW LEVEL SECURITY (RLS) - Recommended for Supabase
-- ============================================================

ALTER TABLE site_info ENABLE ROW LEVEL SECURITY;
ALTER TABLE features ENABLE ROW LEVEL SECURITY;
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

-- Allow public read access
CREATE POLICY "Allow public read access on site_info"
    ON site_info FOR SELECT TO anon USING (true);

CREATE POLICY "Allow public read access on features"
    ON features FOR SELECT TO anon USING (true);

CREATE POLICY "Allow public read access on products"
    ON products FOR SELECT TO anon USING (true);
