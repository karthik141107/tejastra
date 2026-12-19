BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "earthquake_event" (
    "id" bigserial PRIMARY KEY,
    "eventDate" timestamp without time zone NOT NULL,
    "magnitude" double precision NOT NULL,
    "depthKm" double precision NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "locationName" text NOT NULL,
    "source" text NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "land_paper" (
    "id" bigserial PRIMARY KEY,
    "parcelId" bigint NOT NULL,
    "year" bigint NOT NULL,
    "documentNo" text NOT NULL,
    "documentType" text NOT NULL,
    "summary" text NOT NULL,
    "fromParty" text NOT NULL,
    "toParty" text NOT NULL,
    "status" text NOT NULL,
    "source" text NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "parcel_record" (
    "id" bigserial PRIMARY KEY,
    "surveyNo" text NOT NULL,
    "district" text NOT NULL,
    "mandal" text NOT NULL,
    "village" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "radiusM" double precision NOT NULL,
    "zone" text NOT NULL,
    "authority" text NOT NULL,
    "permittedFloors" bigint NOT NULL,
    "maxHeightM" double precision NOT NULL,
    "floorGuidance" text NOT NULL,
    "roadWidthM" double precision NOT NULL,
    "fsiNote" text NOT NULL,
    "soilType" text NOT NULL,
    "groundwaterNote" text NOT NULL,
    "seismicZone" text NOT NULL,
    "currentHolderName" text NOT NULL,
    "ownershipType" text NOT NULL,
    "khataNo" text NOT NULL,
    "landClassification" text NOT NULL,
    "mutationStatus" text NOT NULL,
    "extentLabel" text NOT NULL,
    "historySummary" text NOT NULL,
    "dataSource" text NOT NULL
);


--
-- MIGRATION VERSION FOR landpast
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('landpast', '20261219133111188', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219133111188', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
