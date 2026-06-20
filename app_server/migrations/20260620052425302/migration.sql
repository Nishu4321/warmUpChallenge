BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "cooking_plan" (
    "id" bigserial PRIMARY KEY,
    "dayDescription" text NOT NULL,
    "budgetLimit" double precision NOT NULL,
    "estimatedTotalCost" double precision NOT NULL,
    "isBudgetFeasible" boolean NOT NULL,
    "budgetStatus" text NOT NULL,
    "breakfast" json NOT NULL,
    "lunch" json NOT NULL,
    "dinner" json NOT NULL,
    "groceryList" json NOT NULL,
    "substitutions" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('app', '20260620052425302', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260620052425302', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260129180959368', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129180959368', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260213194423028', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260213194423028', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260129181112269', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260129181112269', "timestamp" = now();


COMMIT;
