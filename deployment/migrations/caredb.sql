CREATE TABLE IF NOT EXISTS "__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL,
    CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId")
);

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE TABLE "Consultations" (
        "Id" uuid NOT NULL,
        "AppointmentId" uuid NOT NULL,
        "PatientId" uuid NOT NULL,
        "DoctorId" uuid NOT NULL,
        "ConsultationType" text NOT NULL,
        "Status" text NOT NULL,
        "MeetingLink" character varying(1000),
        "StartedAt" timestamp with time zone,
        "EndedAt" timestamp with time zone,
        "CreatedAt" timestamp with time zone NOT NULL,
        "UpdatedAt" timestamp with time zone,
        CONSTRAINT "PK_Consultations" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE TABLE "LabOrders" (
        "Id" uuid NOT NULL,
        "ConsultationId" uuid NOT NULL,
        "PatientId" uuid NOT NULL,
        "DoctorId" uuid NOT NULL,
        "AssignedLabId" uuid,
        "ClinicalNotes" character varying(2000),
        "LabOrderStatus" character varying(30) NOT NULL,
        "OrderedAt" timestamp with time zone NOT NULL,
        "AssignedAt" timestamp with time zone,
        "CompletedAt" timestamp with time zone,
        "UpdatedAt" timestamp with time zone,
        CONSTRAINT "PK_LabOrders" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_LabOrders_Consultations_ConsultationId" FOREIGN KEY ("ConsultationId") REFERENCES "Consultations" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE TABLE "MedicalRecords" (
        "Id" uuid NOT NULL,
        "PatientId" uuid NOT NULL,
        "DoctorId" uuid NOT NULL,
        "ConsultationId" uuid NOT NULL,
        "Symptoms" character varying(2000),
        "Diagnosis" character varying(1000) NOT NULL,
        "ClinicalNotes" character varying(5000),
        "TreatmentPlan" character varying(5000),
        "FollowUpDate" date,
        "CreatedAt" timestamp with time zone NOT NULL,
        "UpdatedAt" timestamp with time zone,
        CONSTRAINT "PK_MedicalRecords" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_MedicalRecords_Consultations_ConsultationId" FOREIGN KEY ("ConsultationId") REFERENCES "Consultations" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE TABLE "Prescriptions" (
        "Id" uuid NOT NULL,
        "PatientId" uuid NOT NULL,
        "DoctorId" uuid NOT NULL,
        "ConsultationId" uuid NOT NULL,
        "Notes" character varying(2000),
        "PdfFileUrl" character varying(1000),
        "CreatedAt" timestamp with time zone NOT NULL,
        CONSTRAINT "PK_Prescriptions" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Prescriptions_Consultations_ConsultationId" FOREIGN KEY ("ConsultationId") REFERENCES "Consultations" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE TABLE "LabOrderItems" (
        "Id" uuid NOT NULL,
        "LabOrderId" uuid NOT NULL,
        "TestName" character varying(200) NOT NULL,
        "TestCode" character varying(50),
        "Instructions" character varying(1000),
        "CreatedAt" timestamp with time zone NOT NULL,
        CONSTRAINT "PK_LabOrderItems" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_LabOrderItems_LabOrders_LabOrderId" FOREIGN KEY ("LabOrderId") REFERENCES "LabOrders" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE TABLE "PrescriptionItems" (
        "Id" uuid NOT NULL,
        "PrescriptionId" uuid NOT NULL,
        "MedicineName" character varying(200) NOT NULL,
        "GenericName" character varying(200),
        "DosageForm" character varying(50),
        "Dosage" character varying(100) NOT NULL,
        "Frequency" character varying(100) NOT NULL,
        "Duration" character varying(100) NOT NULL,
        "Instructions" character varying(1000),
        "Quantity" integer,
        "CreatedAt" timestamp with time zone NOT NULL,
        CONSTRAINT "PK_PrescriptionItems" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_PrescriptionItems_Prescriptions_PrescriptionId" FOREIGN KEY ("PrescriptionId") REFERENCES "Prescriptions" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE TABLE "LabResults" (
        "Id" uuid NOT NULL,
        "LabOrderItemId" uuid NOT NULL,
        "LabOrderId" uuid NOT NULL,
        "ResultValue" character varying(500) NOT NULL,
        "Unit" character varying(50),
        "ReferenceRange" character varying(100),
        "Interpretation" character varying(500),
        "Notes" character varying(2000),
        "ReportFileUrl" character varying(1000),
        "ResultDate" timestamp with time zone NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "UpdatedAt" timestamp with time zone,
        CONSTRAINT "PK_LabResults" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_LabResults_LabOrderItems_LabOrderItemId" FOREIGN KEY ("LabOrderItemId") REFERENCES "LabOrderItems" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE UNIQUE INDEX "IX_Consultations_AppointmentId" ON "Consultations" ("AppointmentId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_Consultations_DoctorId" ON "Consultations" ("DoctorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_Consultations_PatientId" ON "Consultations" ("PatientId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_LabOrderItems_LabOrderId" ON "LabOrderItems" ("LabOrderId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_LabOrders_AssignedLabId" ON "LabOrders" ("AssignedLabId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_LabOrders_ConsultationId" ON "LabOrders" ("ConsultationId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_LabOrders_DoctorId" ON "LabOrders" ("DoctorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_LabOrders_LabOrderStatus" ON "LabOrders" ("LabOrderStatus");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_LabOrders_PatientId" ON "LabOrders" ("PatientId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_LabResults_LabOrderId" ON "LabResults" ("LabOrderId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_LabResults_LabOrderItemId" ON "LabResults" ("LabOrderItemId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE UNIQUE INDEX "IX_MedicalRecords_ConsultationId" ON "MedicalRecords" ("ConsultationId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_MedicalRecords_DoctorId" ON "MedicalRecords" ("DoctorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_MedicalRecords_PatientId" ON "MedicalRecords" ("PatientId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_PrescriptionItems_PrescriptionId" ON "PrescriptionItems" ("PrescriptionId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE UNIQUE INDEX "IX_Prescriptions_ConsultationId" ON "Prescriptions" ("ConsultationId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_Prescriptions_DoctorId" ON "Prescriptions" ("DoctorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    CREATE INDEX "IX_Prescriptions_PatientId" ON "Prescriptions" ("PatientId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261031100259_InitialSchema') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261031100259_InitialSchema', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261101095619_ConsultaionEntityChanged') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261101095619_ConsultaionEntityChanged', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261106042743_LabResultChanged') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261106042743_LabResultChanged', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261106094905_LabEntityChanged') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261106094905_LabEntityChanged', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107141235_RemoveObsoleteLabOrderId') THEN
    DROP INDEX "IX_LabResults_LabOrderId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107141235_RemoveObsoleteLabOrderId') THEN
    ALTER TABLE "LabResults" DROP COLUMN "LabOrderId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107141235_RemoveObsoleteLabOrderId') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261107141235_RemoveObsoleteLabOrderId', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114050905_AddPrescriptionPdf') THEN
    ALTER TABLE "Prescriptions" DROP COLUMN "PdfFileUrl";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114050905_AddPrescriptionPdf') THEN
    ALTER TABLE "Prescriptions" ADD "PdfGeneratedAt" timestamp with time zone;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114050905_AddPrescriptionPdf') THEN
    ALTER TABLE "Prescriptions" ADD "PdfStorageKey" character varying(500);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261114050905_AddPrescriptionPdf') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261114050905_AddPrescriptionPdf', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116081220_AddLabResultPdf') THEN
    ALTER TABLE "LabResults" DROP COLUMN "ReportFileUrl";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116081220_AddLabResultPdf') THEN
    ALTER TABLE "LabResults" ADD "ContentType" character varying(100);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116081220_AddLabResultPdf') THEN
    ALTER TABLE "LabResults" ADD "FileSize" bigint;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116081220_AddLabResultPdf') THEN
    ALTER TABLE "LabResults" ADD "PdfFileName" character varying(255);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116081220_AddLabResultPdf') THEN
    ALTER TABLE "LabResults" ADD "PdfStorageKey" character varying(500);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116081220_AddLabResultPdf') THEN
    ALTER TABLE "LabResults" ADD "UploadedAt" timestamp with time zone;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116081220_AddLabResultPdf') THEN
    ALTER TABLE "LabResults" ADD "UploadedBy" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261116081220_AddLabResultPdf') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261116081220_AddLabResultPdf', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120125340_AddLatestChanges') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261120125340_AddLatestChanges', '10.0.4');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120175503_AddPrescriptionClinicalDetails') THEN
    ALTER TABLE "Prescriptions" ADD "ClinicalNotes" character varying(5000);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120175503_AddPrescriptionClinicalDetails') THEN
    ALTER TABLE "Prescriptions" ADD "Diagnosis" character varying(2000);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120175503_AddPrescriptionClinicalDetails') THEN
    ALTER TABLE "Prescriptions" ADD "TreatmentPlan" character varying(3000);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120175503_AddPrescriptionClinicalDetails') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261120175503_AddPrescriptionClinicalDetails', '10.0.4');
    END IF;
END $EF$;
COMMIT;

