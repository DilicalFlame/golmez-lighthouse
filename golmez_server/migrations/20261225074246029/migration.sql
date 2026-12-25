BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "plan" ADD COLUMN "remakeOf" bigint;
ALTER TABLE "plan" ADD COLUMN "consents" json;
ALTER TABLE "plan" ADD COLUMN "shown" boolean NOT NULL DEFAULT false;
ALTER TABLE "plan" ADD COLUMN "hideNames" boolean NOT NULL DEFAULT true;

--
-- MIGRATION VERSION FOR golmez
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('golmez', '20261225074246029', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225074246029', "timestamp" = now();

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
