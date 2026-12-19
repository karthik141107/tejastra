BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "community_report" (
    "id" bigserial PRIMARY KEY,
    "type" text NOT NULL,
    "note" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "risk_feature" (
    "id" bigserial PRIMARY KEY,
    "type" text NOT NULL,
    "name" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "radiusM" double precision NOT NULL,
    "bufferM" double precision NOT NULL,
    "source" text NOT NULL,
    "confidence" double precision NOT NULL
);


--
-- MIGRATION VERSION FOR landpast
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('landpast', '20261219125445535', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219125445535', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
