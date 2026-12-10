do $$
begin
  if not exists (
    select 1 from information_schema.columns
    where table_schema = 'public'
      and table_name = 'business_information'
      and column_name = 'custom_hero_image'
  ) then
    alter table public.business_information add column custom_hero_image text;
    update public.business_information
      set custom_hero_image = custom_jewelry_image
      where custom_jewelry_image is not null;
  end if;
end;
$$;
