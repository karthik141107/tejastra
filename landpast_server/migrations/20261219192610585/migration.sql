BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "risk_feature" ADD COLUMN "height" double precision;

--
-- MIGRATION VERSION FOR landpast
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('landpast', '20261219192610585', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219192610585', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
