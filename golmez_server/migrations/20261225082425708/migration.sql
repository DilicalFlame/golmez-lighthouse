BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "entitlement" (
    "id" bigserial PRIMARY KEY,
    "playerId" bigint NOT NULL,
    "sku" text NOT NULL,
    "code" text NOT NULL,
    "endsAt" timestamp without time zone,
    "left" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "entitlement_once_idx" ON "entitlement" USING btree ("playerId", "code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "feature_switch" (
    "id" bigserial PRIMARY KEY,
    "key" text NOT NULL,
    "value" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "feature_switch__key__unique_idx" ON "feature_switch" USING btree ("key");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "gift_code" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "sku" text NOT NULL,
    "left" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "gift_code__code__unique_idx" ON "gift_code" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "keeper" (
    "id" bigserial PRIMARY KEY,
    "playerId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "keeper__playerId__unique_idx" ON "keeper" USING btree ("playerId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "keeper_log" (
    "id" bigserial PRIMARY KEY,
    "keeperId" bigint NOT NULL,
    "action" text NOT NULL,
    "ref" text NOT NULL,
    "reason" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "plan_mark" (
    "id" bigserial PRIMARY KEY,
    "planId" bigint NOT NULL,
    "keeperId" bigint NOT NULL,
    "score" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "plan_mark_idx" ON "plan_mark" USING btree ("planId", "keeperId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "player" ADD COLUMN "look" text NOT NULL DEFAULT 'mango'::text;
ALTER TABLE "player" ADD COLUMN "restUntil" timestamp without time zone;
ALTER TABLE "player" ADD COLUMN "warning" text;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "player_block" (
    "id" bigserial PRIMARY KEY,
    "playerId" bigint NOT NULL,
    "blockedId" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "player_block_idx" ON "player_block" USING btree ("playerId", "blockedId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "report" ADD COLUMN "closeBy" bigint;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "topic_row" (
    "id" bigserial PRIMARY KEY,
    "text" text NOT NULL,
    "card" json NOT NULL,
    "state" text NOT NULL,
    "approvals" json NOT NULL,
    "plays" bigint NOT NULL DEFAULT 0,
    "skips" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE UNIQUE INDEX "topic_row__text__unique_idx" ON "topic_row" USING btree ("text");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "usage_day" (
    "id" bigserial PRIMARY KEY,
    "day" text NOT NULL,
    "seconds" bigint NOT NULL DEFAULT 0,
    "readings" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE UNIQUE INDEX "usage_day__day__unique_idx" ON "usage_day" USING btree ("day");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "entitlement"
    ADD CONSTRAINT "entitlement_fk_0"
    FOREIGN KEY("playerId")
    REFERENCES "player"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "plan_mark"
    ADD CONSTRAINT "plan_mark_fk_0"
    FOREIGN KEY("planId")
    REFERENCES "plan"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "player_block"
    ADD CONSTRAINT "player_block_fk_0"
    FOREIGN KEY("playerId")
    REFERENCES "player"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "player_block"
    ADD CONSTRAINT "player_block_fk_1"
    FOREIGN KEY("blockedId")
    REFERENCES "player"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR golmez
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('golmez', '20261225082425708', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225082425708', "timestamp" = now();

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
