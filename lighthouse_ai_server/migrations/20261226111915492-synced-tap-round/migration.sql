BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "lighthouse_participant" ADD COLUMN "pendingTapAt" timestamp without time zone;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "lighthouse_room" ADD COLUMN "syncCount" bigint NOT NULL DEFAULT 0;

--
-- MIGRATION VERSION FOR lighthouse_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('lighthouse_ai', '20261226111915492-synced-tap-round', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261226111915492-synced-tap-round', "timestamp" = now();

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
