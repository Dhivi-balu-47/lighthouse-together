BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "contribution" (
    "id" bigserial PRIMARY KEY,
    "sessionRoomId" bigint NOT NULL,
    "roomMemberId" bigint NOT NULL,
    "body" text NOT NULL,
    "symbol" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "room_member" (
    "id" bigserial PRIMARY KEY,
    "sessionRoomId" bigint NOT NULL,
    "authUserId" uuid,
    "displayName" text NOT NULL,
    "colorHex" text NOT NULL DEFAULT '#FFD166'::text,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "room_member__sessionRoomId__authUserId__unique_idx" ON "room_member" USING btree ("sessionRoomId", "authUserId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "session_room" (
    "id" bigserial PRIMARY KEY,
    "hostAuthUserId" uuid,
    "code" text NOT NULL,
    "title" text NOT NULL,
    "prompt" text NOT NULL,
    "targetContributionCount" bigint NOT NULL DEFAULT 5,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "session_room__code__unique_idx" ON "session_room" USING btree ("code");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "contribution"
    ADD CONSTRAINT "contribution_fk_0"
    FOREIGN KEY("sessionRoomId")
    REFERENCES "session_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "contribution"
    ADD CONSTRAINT "contribution_fk_1"
    FOREIGN KEY("roomMemberId")
    REFERENCES "room_member"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "room_member"
    ADD CONSTRAINT "room_member_fk_0"
    FOREIGN KEY("sessionRoomId")
    REFERENCES "session_room"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR lighthouse_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('lighthouse_ai', '20261226041015349', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261226041015349', "timestamp" = now();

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
