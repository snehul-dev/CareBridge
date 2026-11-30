CREATE TABLE IF NOT EXISTS "__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL,
    CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId")
);

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE TABLE "Roles" (
        "Id" uuid NOT NULL,
        "Name" character varying(55) NOT NULL,
        CONSTRAINT "PK_Roles" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE TABLE "Specializations" (
        "Id" uuid NOT NULL,
        "Name" character varying(100) NOT NULL,
        CONSTRAINT "PK_Specializations" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE TABLE "Users" (
        "Id" uuid NOT NULL,
        "FirstName" character varying(50) NOT NULL,
        "LastName" character varying(50) NOT NULL,
        "Email" character varying(50) NOT NULL,
        "PhoneNumber" character varying(20) NOT NULL,
        "PasswordHash" character varying(255) NOT NULL,
        "Gender" integer,
        "DateOfBirth" timestamp with time zone,
        "ProfileImageUrl" text,
        "IsActive" boolean NOT NULL,
        "CreatedAt" timestamp with time zone,
        "UpdatedAt" timestamp with time zone,
        CONSTRAINT "PK_Users" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE TABLE "Address" (
        "Id" uuid NOT NULL,
        "UserId" uuid NOT NULL,
        "AddressLine1" character varying(150) NOT NULL,
        "AddressLine2" character varying(150),
        "City" character varying(150) NOT NULL,
        "State" text NOT NULL,
        "Country" character varying(150) NOT NULL,
        "PostalCode" character varying(20),
        "IsPrimary" boolean NOT NULL DEFAULT FALSE,
        "CreatedAt" timestamp with time zone NOT NULL,
        CONSTRAINT "PK_Address" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Address_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE TABLE "DoctorProfiles" (
        "Id" uuid NOT NULL,
        "UserId" uuid NOT NULL,
        "SpecializationId" uuid NOT NULL,
        "LicenseNumber" character varying(100) NOT NULL,
        "Qualification" character varying(200) NOT NULL,
        "ExperienceYears" integer NOT NULL,
        "ConsultationFee" numeric(10,2) NOT NULL,
        "Bio" character varying(1000),
        "IsVerified" boolean NOT NULL DEFAULT FALSE,
        "CreatedAt" timestamp with time zone NOT NULL,
        "UpdatedAt" timestamp with time zone NOT NULL,
        CONSTRAINT "PK_DoctorProfiles" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_DoctorProfiles_Specializations_SpecializationId" FOREIGN KEY ("SpecializationId") REFERENCES "Specializations" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_DoctorProfiles_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE TABLE "LabProfiles" (
        "Id" uuid NOT NULL,
        "UserId" uuid NOT NULL,
        "LabName" character varying(100) NOT NULL,
        "LicenseNumber" character varying(100) NOT NULL,
        "Description" character varying(1000),
        CONSTRAINT "PK_LabProfiles" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_LabProfiles_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE TABLE "PatientProfiles" (
        "Id" uuid NOT NULL,
        "UserId" uuid NOT NULL,
        "BloodGroup" character varying(5),
        "EmergencyContactName" character varying(100),
        "CreatedAt" timestamp with time zone NOT NULL,
        "UpdatedAt" timestamp with time zone NOT NULL,
        CONSTRAINT "PK_PatientProfiles" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_PatientProfiles_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE TABLE "UserRoles" (
        "UserId" uuid NOT NULL,
        "RoleId" uuid NOT NULL,
        CONSTRAINT "PK_UserRoles" PRIMARY KEY ("UserId", "RoleId"),
        CONSTRAINT "FK_UserRoles_Roles_RoleId" FOREIGN KEY ("RoleId") REFERENCES "Roles" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_UserRoles_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE INDEX "IX_Address_UserId" ON "Address" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE UNIQUE INDEX "IX_DoctorProfiles_LicenseNumber" ON "DoctorProfiles" ("LicenseNumber");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE INDEX "IX_DoctorProfiles_SpecializationId" ON "DoctorProfiles" ("SpecializationId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE UNIQUE INDEX "IX_DoctorProfiles_UserId" ON "DoctorProfiles" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE UNIQUE INDEX "IX_LabProfiles_LicenseNumber" ON "LabProfiles" ("LicenseNumber");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE UNIQUE INDEX "IX_LabProfiles_UserId" ON "LabProfiles" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE UNIQUE INDEX "IX_PatientProfiles_UserId" ON "PatientProfiles" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE UNIQUE INDEX "IX_Roles_Name" ON "Roles" ("Name");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE UNIQUE INDEX "IX_Specializations_Name" ON "Specializations" ("Name");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE INDEX "IX_UserRoles_RoleId" ON "UserRoles" ("RoleId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE UNIQUE INDEX "IX_Users_Email" ON "Users" ("Email");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    CREATE UNIQUE INDEX "IX_Users_PhoneNumber" ON "Users" ("PhoneNumber");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009142742_InitialCreate') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261009142742_InitialCreate', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009155008_roleseeded') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261009155008_roleseeded', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009161303_AddRoleSeedData') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261009161303_AddRoleSeedData', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009162625_AddRoleSeedDataV2') THEN
    INSERT INTO "Roles" ("Id", "Name")
    VALUES ('11111111-1111-1111-1111-111111111111', 'Patient');
    INSERT INTO "Roles" ("Id", "Name")
    VALUES ('22222222-2222-2222-2222-222222222222', 'Doctor');
    INSERT INTO "Roles" ("Id", "Name")
    VALUES ('33333333-3333-3333-3333-333333333333', 'Lab');
    INSERT INTO "Roles" ("Id", "Name")
    VALUES ('44444444-4444-4444-4444-444444444444', 'Admin');
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261009162625_AddRoleSeedDataV2') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261009162625_AddRoleSeedDataV2', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012054212_userprofileupdated') THEN
    ALTER TABLE "PatientProfiles" ADD "MedicalHistory" text;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012054212_userprofileupdated') THEN
    ALTER TABLE "DoctorProfiles" ADD "City" character varying(100);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012054212_userprofileupdated') THEN
    ALTER TABLE "DoctorProfiles" ADD "District" character varying(100);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012054212_userprofileupdated') THEN
    ALTER TABLE "DoctorProfiles" ADD "HospitalOrClinicName" text;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012054212_userprofileupdated') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261012054212_userprofileupdated', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012082033_UpdateUserEmailLength') THEN
    ALTER TABLE "LabProfiles" ADD "AddressLine" character varying(250) NOT NULL DEFAULT '';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012082033_UpdateUserEmailLength') THEN
    ALTER TABLE "LabProfiles" ADD "Bio" character varying(1000);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012082033_UpdateUserEmailLength') THEN
    ALTER TABLE "LabProfiles" ADD "City" character varying(100) NOT NULL DEFAULT '';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012082033_UpdateUserEmailLength') THEN
    ALTER TABLE "LabProfiles" ADD "CreatedAt" timestamp with time zone NOT NULL DEFAULT TIMESTAMPTZ '-infinity';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012082033_UpdateUserEmailLength') THEN
    ALTER TABLE "LabProfiles" ADD "District" character varying(100) NOT NULL DEFAULT '';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012082033_UpdateUserEmailLength') THEN
    ALTER TABLE "LabProfiles" ADD "IsVerified" boolean NOT NULL DEFAULT FALSE;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012082033_UpdateUserEmailLength') THEN
    ALTER TABLE "LabProfiles" ADD "State" character varying(100) NOT NULL DEFAULT '';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012082033_UpdateUserEmailLength') THEN
    ALTER TABLE "LabProfiles" ADD "UpdatedAt" timestamp with time zone NOT NULL DEFAULT TIMESTAMPTZ '-infinity';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012082033_UpdateUserEmailLength') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261012082033_UpdateUserEmailLength', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012105031_SeedDoctorSpecialization') THEN
    ALTER TABLE "Users" ALTER COLUMN "LastName" TYPE character varying(100);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012105031_SeedDoctorSpecialization') THEN
    ALTER TABLE "Users" ALTER COLUMN "FirstName" TYPE character varying(100);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012105031_SeedDoctorSpecialization') THEN
    ALTER TABLE "Users" ALTER COLUMN "Email" TYPE character varying(255);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012105031_SeedDoctorSpecialization') THEN
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000001', 'General Medicine');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000002', 'Neurology');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000003', 'Psychiatry');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000004', 'Obstetrics & Gynecology');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000005', 'Ophthalmology');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000006', 'ENT (Otorhinolaryngology)');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000007', 'Pulmonology');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000008', 'Gastroenterology');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000009', 'Nephrology');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000010', 'Urology');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000011', 'Endocrinology');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000012', 'General Surgery');
    INSERT INTO "Specializations" ("Id", "Name")
    VALUES ('10000000-0000-0000-0000-000000000013', 'Dentistry');
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012105031_SeedDoctorSpecialization') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261012105031_SeedDoctorSpecialization', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261012135510_RefreshtokenAdded') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261012135510_RefreshtokenAdded', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261013054100_UpdatedTimeChanged') THEN
    ALTER TABLE "Users" ALTER COLUMN "DateOfBirth" TYPE date;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261013054100_UpdatedTimeChanged') THEN
    ALTER TABLE "PatientProfiles" ALTER COLUMN "UpdatedAt" DROP NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261013054100_UpdatedTimeChanged') THEN
    CREATE TABLE "RefreshTokens" (
        "Id" uuid NOT NULL,
        "UserId" uuid NOT NULL,
        "TokenHash" character varying(64) NOT NULL,
        "Role" character varying(20) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "ExpiresAt" timestamp with time zone NOT NULL,
        "RevokedAt" timestamp with time zone,
        CONSTRAINT "PK_RefreshTokens" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_RefreshTokens_Users_UserId" FOREIGN KEY ("UserId") REFERENCES "Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261013054100_UpdatedTimeChanged') THEN
    CREATE UNIQUE INDEX "IX_RefreshTokens_TokenHash" ON "RefreshTokens" ("TokenHash");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261013054100_UpdatedTimeChanged') THEN
    CREATE INDEX "IX_RefreshTokens_UserId" ON "RefreshTokens" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261013054100_UpdatedTimeChanged') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261013054100_UpdatedTimeChanged', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261013091446_UpdateTimeMakeFalse') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261013091446_UpdateTimeMakeFalse', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261013125323_MobileUniqueConstraintRemoved') THEN
    DROP INDEX "IX_Users_PhoneNumber";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261013125323_MobileUniqueConstraintRemoved') THEN
    ALTER TABLE "LabProfiles" ALTER COLUMN "UpdatedAt" DROP NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261013125323_MobileUniqueConstraintRemoved') THEN
    ALTER TABLE "DoctorProfiles" ALTER COLUMN "UpdatedAt" DROP NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261013125323_MobileUniqueConstraintRemoved') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261013125323_MobileUniqueConstraintRemoved', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261015090812_DoctorEntity changed') THEN
    ALTER TABLE "DoctorProfiles" ADD "Address" character varying(250) NOT NULL DEFAULT '';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261015090812_DoctorEntity changed') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261015090812_DoctorEntity changed', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261106100711_LabEntityChanged') THEN
    ALTER TABLE "LabProfiles" ADD "IsActive" boolean NOT NULL DEFAULT FALSE;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261106100711_LabEntityChanged') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261106100711_LabEntityChanged', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "Users" ADD "BlockReason" text;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "Users" ADD "BlockedAt" timestamp with time zone;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "Users" ADD "BlockedBy" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "LabProfiles" ADD "RejectionReason" text;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "LabProfiles" ADD "VerificationStatus" integer NOT NULL DEFAULT 0;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "LabProfiles" ADD "VerifiedAt" timestamp with time zone;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "LabProfiles" ADD "VerifiedBy" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "DoctorProfiles" ADD "IsActive" boolean NOT NULL DEFAULT FALSE;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "DoctorProfiles" ADD "RejectionReason" text;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "DoctorProfiles" ADD "VerificationStatus" integer NOT NULL DEFAULT 0;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "DoctorProfiles" ADD "VerifiedAt" timestamp with time zone;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    ALTER TABLE "DoctorProfiles" ADD "VerifiedBy" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261108145152_userentitiesChanged') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261108145152_userentitiesChanged', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114095053_AddUserBlockFields') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261114095053_AddUserBlockFields', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120125533_UpdateUserServiceDatabase') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261120125533_UpdateUserServiceDatabase', '10.0.4');
    END IF;
END $EF$;
COMMIT;

