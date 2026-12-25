BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "hall" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "hostId" bigint NOT NULL,
    "topic" json NOT NULL,
    "pace" text NOT NULL,
    "stage" text NOT NULL,
    "people" json NOT NULL,
    "sittings" json NOT NULL,
    "pours" json NOT NULL,
    "message" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "closedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "hall_open_code_idx" ON "hall" USING btree ("code", "closedAt");


--
-- MIGRATION VERSION FOR golmez
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('golmez', '20261225080134590', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225080134590', "timestamp" = now();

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
