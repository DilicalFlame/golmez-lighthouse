BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "gift_code" ADD COLUMN "note" text;
ALTER TABLE "gift_code" ADD COLUMN "fromName" text;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "player" ADD COLUMN "chair" text NOT NULL DEFAULT 'stool'::text;
ALTER TABLE "player" ADD COLUMN "cup" text NOT NULL DEFAULT 'glass'::text;
ALTER TABLE "player" ADD COLUMN "hideShop" boolean NOT NULL DEFAULT false;
ALTER TABLE "player" ALTER COLUMN "look" SET DEFAULT 'roof'::text;

--
-- MIGRATION VERSION FOR golmez
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('golmez', '20261225121741984-your-place', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225121741984-your-place', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
