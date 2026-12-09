alter table public.business_information
  add column if not exists about_storefront_image text,
  add column if not exists about_interior_image text,
  add column if not exists about_display_image text,
  add column if not exists services_hero_image text,
  add column if not exists custom_jewelry_image text,
  add column if not exists contact_hero_image text;
