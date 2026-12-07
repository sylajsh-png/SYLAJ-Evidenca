BEGIN;
ALTER TABLE public.sylaj_bager_dnevnik ADD COLUMN IF NOT EXISTS fuel_type text NOT NULL DEFAULT 'diesel' CHECK (fuel_type IN ('diesel','petrol','adblue')), ADD COLUMN IF NOT EXISTS price_per_litre numeric(12,3) CHECK (price_per_litre >= 0);
ALTER TABLE public.sylaj_gorivo_vnosi ADD COLUMN IF NOT EXISTS fuel_type text NOT NULL DEFAULT 'diesel' CHECK (fuel_type IN ('diesel','petrol','adblue')), ADD COLUMN IF NOT EXISTS price_per_litre numeric(12,3) CHECK (price_per_litre >= 0);
COMMIT;
