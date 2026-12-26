BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "lighthouse_participant" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "nickname" text NOT NULL,
    "isHost" boolean NOT NULL DEFAULT false,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "lighthouse_room" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "hostParticipantId" bigint,
    "state" text NOT NULL DEFAULT 'waiting'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "endedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "lighthouse_room__code__unique_idx" ON "lighthouse_room" USING btree ("code");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "lighthouse_participant"
    ADD CONSTRAINT "lighthouse_participant_fk_0"
    FOREIGN KEY("roomId")
    REFERENCES "lighthouse_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR lighthouse_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('lighthouse_ai', '20261226085516408-lighthouse-feature-one', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261226085516408-lighthouse-feature-one', "timestamp" = now();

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
