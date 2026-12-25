BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "hall" ADD COLUMN "swapped" boolean NOT NULL DEFAULT false;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "plan" ADD COLUMN "shownAt" timestamp without time zone;
ALTER TABLE "plan" ADD COLUMN "waiting" boolean NOT NULL DEFAULT false;
ALTER TABLE "plan" ADD COLUMN "cleared" boolean NOT NULL DEFAULT false;
ALTER TABLE "plan" ADD COLUMN "wordsGone" boolean NOT NULL DEFAULT false;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "plan_pour" (
    "id" bigserial PRIMARY KEY,
    "planId" bigint NOT NULL,
    "playerId" bigint NOT NULL,
    "value" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "plan_pour_idx" ON "plan_pour" USING btree ("planId", "playerId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "player" ADD COLUMN "textSize" bigint NOT NULL DEFAULT 0;
ALTER TABLE "player" ADD COLUMN "calm" boolean NOT NULL DEFAULT false;
ALTER TABLE "player" ADD COLUMN "captions" boolean NOT NULL DEFAULT true;
ALTER TABLE "player" ADD COLUMN "alwaysType" boolean NOT NULL DEFAULT false;
ALTER TABLE "player" ADD COLUMN "keepWords" boolean NOT NULL DEFAULT true;
ALTER TABLE "player" ADD COLUMN "owlLanguage" text NOT NULL DEFAULT 'english'::text;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "problem" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "by" text NOT NULL,
    "prize" text NOT NULL,
    "closesAt" timestamp without time zone NOT NULL,
    "winnerId" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "problem_entry" (
    "id" bigserial PRIMARY KEY,
    "problemId" bigint NOT NULL,
    "planId" bigint NOT NULL,
    "agreed" json NOT NULL,
    "sent" boolean NOT NULL DEFAULT false
);

-- Indexes
CREATE UNIQUE INDEX "problem_entry_idx" ON "problem_entry" USING btree ("problemId", "planId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "problem_vote" (
    "id" bigserial PRIMARY KEY,
    "problemId" bigint NOT NULL,
    "entryId" bigint NOT NULL,
    "keeperId" bigint NOT NULL,
    "reason" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "problem_vote_idx" ON "problem_vote" USING btree ("problemId", "keeperId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "plan_pour"
    ADD CONSTRAINT "plan_pour_fk_0"
    FOREIGN KEY("planId")
    REFERENCES "plan"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "plan_pour"
    ADD CONSTRAINT "plan_pour_fk_1"
    FOREIGN KEY("playerId")
    REFERENCES "player"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "problem_entry"
    ADD CONSTRAINT "problem_entry_fk_0"
    FOREIGN KEY("problemId")
    REFERENCES "problem"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "problem_entry"
    ADD CONSTRAINT "problem_entry_fk_1"
    FOREIGN KEY("planId")
    REFERENCES "plan"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "problem_vote"
    ADD CONSTRAINT "problem_vote_fk_0"
    FOREIGN KEY("problemId")
    REFERENCES "problem"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "problem_vote"
    ADD CONSTRAINT "problem_vote_fk_1"
    FOREIGN KEY("entryId")
    REFERENCES "problem_entry"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR golmez
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('golmez', '20261225085733954', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225085733954', "timestamp" = now();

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
