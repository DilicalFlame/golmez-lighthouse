BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "circle" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "code" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "circle__code__unique_idx" ON "circle" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "circle_member" (
    "id" bigserial PRIMARY KEY,
    "circleId" bigint NOT NULL,
    "playerId" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "circle_member_idx" ON "circle_member" USING btree ("circleId", "playerId");
CREATE INDEX "circle_member_player_idx" ON "circle_member" USING btree ("playerId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "circle_member"
    ADD CONSTRAINT "circle_member_fk_0"
    FOREIGN KEY("circleId")
    REFERENCES "circle"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "circle_member"
    ADD CONSTRAINT "circle_member_fk_1"
    FOREIGN KEY("playerId")
    REFERENCES "player"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR golmez
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('golmez', '20261225080925895', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225080925895', "timestamp" = now();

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
