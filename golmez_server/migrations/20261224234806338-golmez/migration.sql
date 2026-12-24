BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "plan" (
    "id" bigserial PRIMARY KEY,
    "sittingId" bigint NOT NULL,
    "title" text NOT NULL,
    "topic" json NOT NULL,
    "shape" text NOT NULL,
    "pieces" json NOT NULL,
    "chits" json NOT NULL,
    "people" json NOT NULL,
    "points" json NOT NULL,
    "asText" text NOT NULL,
    "sealed" boolean NOT NULL,
    "agreedByAll" boolean NOT NULL,
    "verdict" json,
    "score" bigint,
    "stars" bigint NOT NULL DEFAULT 0,
    "worked" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "plan_member" (
    "id" bigserial PRIMARY KEY,
    "planId" bigint NOT NULL,
    "playerId" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "plan_member_idx" ON "plan_member" USING btree ("planId", "playerId");
CREATE INDEX "plan_member_player_idx" ON "plan_member" USING btree ("playerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "player" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "nickname" text NOT NULL,
    "person" bigint NOT NULL,
    "adultDeclaredAt" timestamp without time zone NOT NULL,
    "stars" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastSeenAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "player__authUserId__unique_idx" ON "player" USING btree ("authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "report" (
    "id" bigserial PRIMARY KEY,
    "sittingId" bigint NOT NULL,
    "reporterId" bigint NOT NULL,
    "targetId" bigint,
    "reason" text NOT NULL,
    "note" text,
    "excerpt" text,
    "state" text NOT NULL DEFAULT 'open'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "sitting" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "hostId" bigint NOT NULL,
    "phase" text NOT NULL,
    "snapshot" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "closedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "sitting_open_code_idx" ON "sitting" USING btree ("code", "closedAt");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "plan"
    ADD CONSTRAINT "plan_fk_0"
    FOREIGN KEY("sittingId")
    REFERENCES "sitting"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "plan_member"
    ADD CONSTRAINT "plan_member_fk_0"
    FOREIGN KEY("planId")
    REFERENCES "plan"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "plan_member"
    ADD CONSTRAINT "plan_member_fk_1"
    FOREIGN KEY("playerId")
    REFERENCES "player"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR golmez
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('golmez', '20261224234806338-golmez', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224234806338-golmez', "timestamp" = now();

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
