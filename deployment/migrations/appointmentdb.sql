CREATE TABLE IF NOT EXISTS "__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL,
    CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId")
);

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019065125_InitialAppointmentCreate') THEN
    CREATE TABLE "Appointments" (
        "Id" uuid NOT NULL,
        "PatientId" uuid NOT NULL,
        "DoctorId" uuid NOT NULL,
        "AppointmentDate" date NOT NULL,
        "StartTime" time without time zone NOT NULL,
        "EndTime" time without time zone NOT NULL,
        "AppointmentType" character varying(20) NOT NULL,
        "Status" character varying(20) NOT NULL,
        "Reason" character varying(1000) NOT NULL,
        "Notes" character varying(2000),
        "CreatedAt" timestamp with time zone NOT NULL,
        "UpdatedAt" timestamp with time zone,
        CONSTRAINT "PK_Appointments" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_Appointments_TimeRange" CHECK ("EndTime" > "StartTime")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019065125_InitialAppointmentCreate') THEN
    CREATE TABLE "DoctorAvailabilities" (
        "Id" uuid NOT NULL,
        "DoctorId" uuid NOT NULL,
        "DayOfWeek" character varying(10) NOT NULL,
        "StartTime" time without time zone NOT NULL,
        "EndTime" time without time zone NOT NULL,
        "IsAvailable" boolean NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "UpdatedAt" timestamp with time zone,
        CONSTRAINT "PK_DoctorAvailabilities" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_DoctorAvailabilities_TimeRange" CHECK ("EndTime" > "StartTime")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019065125_InitialAppointmentCreate') THEN
    CREATE TABLE "DoctorUnavailablePeriods" (
        "Id" uuid NOT NULL,
        "DoctorId" uuid NOT NULL,
        "StartDate" date NOT NULL,
        "EndDate" date NOT NULL,
        "Reason" character varying(500),
        "CreatedAt" timestamp with time zone NOT NULL,
        CONSTRAINT "PK_DoctorUnavailablePeriods" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_DoctorUnavailablePeriods_DateRange" CHECK ("EndDate" >= "StartDate")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019065125_InitialAppointmentCreate') THEN
    CREATE TABLE "ReferralRequests" (
        "Id" uuid NOT NULL,
        "PatientId" uuid NOT NULL,
        "FromDoctorId" uuid NOT NULL,
        "ToDoctorId" uuid NOT NULL,
        "AppointmentId" uuid NOT NULL,
        "Reason" character varying(1000) NOT NULL,
        "Notes" character varying(2000),
        "Status" character varying(20) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "UpdatedAt" timestamp with time zone,
        CONSTRAINT "PK_ReferralRequests" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_ReferralRequests_Appointments_AppointmentId" FOREIGN KEY ("AppointmentId") REFERENCES "Appointments" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019065125_InitialAppointmentCreate') THEN
    CREATE INDEX "IX_Appointments_DoctorId_AppointmentDate_Status" ON "Appointments" ("DoctorId", "AppointmentDate", "Status");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019065125_InitialAppointmentCreate') THEN
    CREATE INDEX "IX_Appointments_PatientId_AppointmentDate" ON "Appointments" ("PatientId", "AppointmentDate");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019065125_InitialAppointmentCreate') THEN
    CREATE INDEX "IX_DoctorAvailabilities_DoctorId_DayOfWeek" ON "DoctorAvailabilities" ("DoctorId", "DayOfWeek");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019065125_InitialAppointmentCreate') THEN
    CREATE INDEX "IX_DoctorUnavailablePeriods_DoctorId_StartDate_EndDate" ON "DoctorUnavailablePeriods" ("DoctorId", "StartDate", "EndDate");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019065125_InitialAppointmentCreate') THEN
    CREATE INDEX "IX_ReferralRequests_AppointmentId" ON "ReferralRequests" ("AppointmentId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019065125_InitialAppointmentCreate') THEN
    CREATE INDEX "IX_ReferralRequests_ToDoctorId_Status" ON "ReferralRequests" ("ToDoctorId", "Status");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019065125_InitialAppointmentCreate') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261019065125_InitialAppointmentCreate', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261021050431_AddAppointmentConcurrencyProtection') THEN
    CREATE EXTENSION IF NOT EXISTS btree_gist;

    ALTER TABLE "Appointments"
    ADD CONSTRAINT "EX_Appointments_Doctor_Time_NoOverlap"
    EXCLUDE USING gist
    (
        "DoctorId" WITH =,
        tsrange(
            "AppointmentDate" + "StartTime",
            "AppointmentDate" + "EndTime",
            '[)'
        ) WITH &&
    )
    WHERE ("Status" IN ('Pending', 'Confirmed'));
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261021050431_AddAppointmentConcurrencyProtection') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261021050431_AddAppointmentConcurrencyProtection', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261025122708_AddAvailableDateToDoctorAvailability') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261025122708_AddAvailableDateToDoctorAvailability', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261026075803_InitialAppointmentSchema') THEN
    ALTER TABLE "DoctorAvailabilities" RENAME COLUMN "DayOfWeek" TO "AvailableDate";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261026075803_InitialAppointmentSchema') THEN
    ALTER INDEX "IX_DoctorAvailabilities_DoctorId_DayOfWeek" RENAME TO "IX_DoctorAvailabilities_DoctorId_AvailableDate";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261026075803_InitialAppointmentSchema') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261026075803_InitialAppointmentSchema', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261026100849_ChangeAvailableDateToDate') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261026100849_ChangeAvailableDateToDate', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261112054214_AddUnavailablePeriodAppointmentTracking') THEN
    ALTER TABLE "DoctorAvailabilities"
    ALTER COLUMN "AvailableDate" TYPE date
    USING "AvailableDate"::date;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261112054214_AddUnavailablePeriodAppointmentTracking') THEN
    ALTER TABLE "Appointments" ADD "StatusBeforeUnavailable" character varying(20);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261112054214_AddUnavailablePeriodAppointmentTracking') THEN
    ALTER TABLE "Appointments" ADD "UnavailablePeriodId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261112054214_AddUnavailablePeriodAppointmentTracking') THEN
    CREATE INDEX "IX_Appointments_UnavailablePeriodId" ON "Appointments" ("UnavailablePeriodId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261112054214_AddUnavailablePeriodAppointmentTracking') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261112054214_AddUnavailablePeriodAppointmentTracking', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120125628_UpdateAppointmentServiceDatabase') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261120125628_UpdateAppointmentServiceDatabase', '10.0.4');
    END IF;
END $EF$;
COMMIT;

