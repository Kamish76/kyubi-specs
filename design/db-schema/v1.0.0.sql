-- =============================================================================
-- Kyubi (QB) — MVP PostgreSQL Schema v1.0.0
-- Target: PostgreSQL (Neon / Supabase compatible)
-- Conventions:
--   * Every table uses server-only `id bigint GENERATED ALWAYS AS IDENTITY` PK
--   * Global identity via `uuid uuid NOT NULL UNIQUE`
--   * Cross-table relationships use `*_uuid` (no server REFERENCES on syncable
--     tables per db-design-choices.md §3)
--   * Soft deletes via `archived_at timestamptz` + partial unique indexes
-- =============================================================================

BEGIN;

-- -----------------------------------------------------------------------------
-- 1. Enums (idempotent)
-- -----------------------------------------------------------------------------
DO $$ BEGIN
  CREATE TYPE public.user_role AS ENUM (
    'system_admin',
    'admin',
    'moderator',
    'contributor'
  );
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.ping_status AS ENUM (
    'unverified',
    'verified',
    'expired',
    'hidden'
  );
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

DO $$ BEGIN
  CREATE TYPE public.vote_type AS ENUM (
    'legit',
    'gone'
  );
EXCEPTION WHEN duplicate_object THEN NULL;
END $$;

-- -----------------------------------------------------------------------------
-- 2. Account (User Identity & Private Progression)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.account (
  id                      bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid                    uuid NOT NULL UNIQUE,
  google_sub              text,
  email                   text NOT NULL,
  display_name            text NOT NULL,
  role                    public.user_role NOT NULL DEFAULT 'contributor',
  personal_xp             integer NOT NULL DEFAULT 0,
  scout_rank              text NOT NULL DEFAULT 'Initiate',
  analytics_consent       boolean NOT NULL DEFAULT false,
  analytics_consent_at    timestamptz,
  posting_cooldown_until  timestamptz,
  is_banned               boolean NOT NULL DEFAULT false,
  created_at              timestamptz NOT NULL DEFAULT now(),
  updated_at              timestamptz NOT NULL DEFAULT now(),
  archived_at             timestamptz,
  CONSTRAINT account_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_account_email_live
  ON public.account (email) WHERE archived_at IS NULL;

CREATE UNIQUE INDEX IF NOT EXISTS idx_account_google_sub_live
  ON public.account (google_sub) WHERE google_sub IS NOT NULL AND archived_at IS NULL;

-- -----------------------------------------------------------------------------
-- 3. Category (Configurable Ping Categories & Retention TTLs)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.category (
  id                bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid              uuid NOT NULL UNIQUE,
  slug              text NOT NULL,
  name              text NOT NULL,
  ttl_minutes       integer NOT NULL DEFAULT 240,
  dedup_radius_m    integer NOT NULL DEFAULT 150,
  verify_threshold  integer NOT NULL DEFAULT 3,
  expire_threshold  integer NOT NULL DEFAULT 3,
  is_active         boolean NOT NULL DEFAULT true,
  created_by        uuid,
  created_at        timestamptz NOT NULL DEFAULT now(),
  updated_at        timestamptz NOT NULL DEFAULT now(),
  archived_at       timestamptz,
  CONSTRAINT category_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_category_slug_live
  ON public.category (slug) WHERE archived_at IS NULL;

-- -----------------------------------------------------------------------------
-- 4. Zone Anchor (Coarse Public Road / Zone Snapping Anchors)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.zone_anchor (
  id          bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid        uuid NOT NULL UNIQUE,
  zone_code   text NOT NULL,
  name        text NOT NULL,
  lat_coarse  double precision NOT NULL,
  lng_coarse  double precision NOT NULL,
  radius_m    integer NOT NULL DEFAULT 150 CHECK (radius_m >= 100),
  created_by  uuid,
  created_at  timestamptz NOT NULL DEFAULT now(),
  updated_at  timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz,
  CONSTRAINT zone_anchor_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_zone_anchor_code_live
  ON public.zone_anchor (zone_code) WHERE archived_at IS NULL;

-- -----------------------------------------------------------------------------
-- 5. Ping (Location-Snapped, Time-Limited Community Updates)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ping (
  id                bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid              uuid NOT NULL UNIQUE,
  category_uuid     uuid NOT NULL,
  zone_anchor_uuid  uuid,
  title             text NOT NULL,
  note              text,
  lat_snapped       double precision NOT NULL,
  lng_snapped       double precision NOT NULL,
  radius_m          integer NOT NULL DEFAULT 150 CHECK (radius_m >= 100),
  status            public.ping_status NOT NULL DEFAULT 'unverified',
  legit_count       integer NOT NULL DEFAULT 0,
  gone_count        integer NOT NULL DEFAULT 0,
  xp_awarded        integer NOT NULL DEFAULT 0 CHECK (xp_awarded >= 0 AND xp_awarded <= 50),
  expires_at        timestamptz NOT NULL,
  verified_at       timestamptz,
  created_by        uuid NOT NULL,
  created_at        timestamptz NOT NULL DEFAULT now(),
  updated_at        timestamptz NOT NULL DEFAULT now(),
  archived_at       timestamptz,
  CONSTRAINT ping_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS idx_ping_category ON public.ping (category_uuid);
CREATE INDEX IF NOT EXISTS idx_ping_zone_anchor ON public.ping (zone_anchor_uuid);
CREATE INDEX IF NOT EXISTS idx_ping_active_expires
  ON public.ping (status, expires_at) WHERE archived_at IS NULL;

-- -----------------------------------------------------------------------------
-- 6. Ping Vote (1-Tap Legit / Gone Offline-Queued Verifications)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ping_vote (
  id          bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid        uuid NOT NULL UNIQUE,
  ping_uuid   uuid NOT NULL,
  voter_uuid  uuid NOT NULL,
  vote        public.vote_type NOT NULL,
  queued_at   timestamptz NOT NULL,
  created_at  timestamptz NOT NULL DEFAULT now(),
  updated_at  timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz,
  CONSTRAINT ping_vote_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS idx_ping_vote_ping ON public.ping_vote (ping_uuid);
CREATE UNIQUE INDEX IF NOT EXISTS idx_ping_vote_unique_live
  ON public.ping_vote (ping_uuid, voter_uuid) WHERE archived_at IS NULL;

-- -----------------------------------------------------------------------------
-- 7. XP Ledger (Append-Only Personal XP Events)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.xp_ledger (
  id            bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid          uuid NOT NULL UNIQUE,
  account_uuid  uuid NOT NULL,
  ping_uuid     uuid,
  delta_xp      integer NOT NULL,
  reason        text NOT NULL,
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now(),
  archived_at   timestamptz,
  CONSTRAINT xp_ledger_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS idx_xp_ledger_account ON public.xp_ledger (account_uuid);
CREATE INDEX IF NOT EXISTS idx_xp_ledger_ping ON public.xp_ledger (ping_uuid);

-- -----------------------------------------------------------------------------
-- 8. Cosmetic Unlock (Non-Convertible Widget Themes & Stickers)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.cosmetic_unlock (
  id            bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid          uuid NOT NULL UNIQUE,
  account_uuid  uuid NOT NULL,
  cosmetic_key  text NOT NULL,
  is_equipped   boolean NOT NULL DEFAULT false,
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now(),
  archived_at   timestamptz,
  CONSTRAINT cosmetic_unlock_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_cosmetic_unlock_live
  ON public.cosmetic_unlock (account_uuid, cosmetic_key) WHERE archived_at IS NULL;

-- -----------------------------------------------------------------------------
-- 9. Guideline Hit (Private Moderation Strikes — No Visible Reputation)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.guideline_hit (
  id                  bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid                uuid NOT NULL UNIQUE,
  ping_uuid           uuid,
  target_account_uuid uuid NOT NULL,
  moderator_uuid      uuid NOT NULL,
  reason              text NOT NULL,
  is_active           boolean NOT NULL DEFAULT true,
  expires_at          timestamptz,
  created_at          timestamptz NOT NULL DEFAULT now(),
  updated_at          timestamptz NOT NULL DEFAULT now(),
  archived_at         timestamptz,
  CONSTRAINT guideline_hit_pkey PRIMARY KEY (id)
);

CREATE INDEX IF NOT EXISTS idx_guideline_hit_target
  ON public.guideline_hit (target_account_uuid) WHERE archived_at IS NULL;
CREATE INDEX IF NOT EXISTS idx_guideline_hit_ping ON public.guideline_hit (ping_uuid);

-- -----------------------------------------------------------------------------
-- 10. App Setting (Key-Value Config Rows per db-design-choices.md §7)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.app_setting (
  id          bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  uuid        uuid NOT NULL UNIQUE,
  feature     text NOT NULL,
  name        text NOT NULL,
  value       text NOT NULL,
  created_by  uuid,
  created_at  timestamptz NOT NULL DEFAULT now(),
  updated_at  timestamptz NOT NULL DEFAULT now(),
  archived_at timestamptz,
  CONSTRAINT app_setting_pkey PRIMARY KEY (id)
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_app_setting_key_live
  ON public.app_setting (feature, name) WHERE archived_at IS NULL;

-- -----------------------------------------------------------------------------
-- 11. Idempotent Seed Data (MVP Categories)
-- -----------------------------------------------------------------------------
INSERT INTO public.category (uuid, slug, name, ttl_minutes, dedup_radius_m, verify_threshold, expire_threshold)
VALUES
  ('10000000-0000-4000-8000-000000000001', 'road-commute', 'Road / Commute', 120, 150, 3, 3),
  ('10000000-0000-4000-8000-000000000002', 'food-popups', 'Food / Pop-ups', 240, 150, 3, 3),
  ('10000000-0000-4000-8000-000000000003', 'local-utility', 'Local Utility', 240, 150, 3, 3)
ON CONFLICT (uuid) DO NOTHING;

COMMIT;
