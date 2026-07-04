DROP DATABASE IF EXISTS hospital_management_analytics;

CREATE DATABASE hospital_management_analytics;

USE hospital_management_analytics;

CREATE TABLE Patients (
    PatientID VARCHAR(20) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Gender VARCHAR(20),
    BloodType VARCHAR(5)
);

DESCRIBE Patients;

CREATE TABLE Patient_Contacts (
    ContactID VARCHAR(20) PRIMARY KEY,
    PatientID VARCHAR(20) NOT NULL,
    Address VARCHAR(255),
    Phone VARCHAR(30),
    Email VARCHAR(100),

    CONSTRAINT fk_patient_contacts_patient
        FOREIGN KEY (PatientID)
        REFERENCES Patients(PatientID)
);

DESCRIBE Patient_Contacts;

SHOW CREATE TABLE Patient_Contacts;

CREATE TABLE Providers_Master (
    ProviderID VARCHAR(20) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Specialty VARCHAR(100)
);

CREATE TABLE Facilities_Master (
    FacilityID VARCHAR(20) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Type VARCHAR(50)
);

CREATE TABLE Encounters_Log (
    EncounterID VARCHAR(20) PRIMARY KEY,
    PatientID VARCHAR(20) NOT NULL,
    ProviderID VARCHAR(20) NOT NULL,
    FacilityID VARCHAR(20) NOT NULL,
    EncounterDate DATE NOT NULL,
    EncounterType VARCHAR(50),

    CONSTRAINT fk_encounter_patient
        FOREIGN KEY (PatientID)
        REFERENCES Patients(PatientID),

    CONSTRAINT fk_encounter_provider
        FOREIGN KEY (ProviderID)
        REFERENCES Providers_Master(ProviderID),

    CONSTRAINT fk_encounter_facility
        FOREIGN KEY (FacilityID)
        REFERENCES Facilities_Master(FacilityID)
);

CREATE TABLE Diagnoses (
    DiagnosisID VARCHAR(20) PRIMARY KEY,
    EncounterID VARCHAR(20) NOT NULL,
    ICD10Code VARCHAR(20),
    DiagnosisDescription VARCHAR(255),

    CONSTRAINT fk_diagnosis_encounter
        FOREIGN KEY (EncounterID)
        REFERENCES Encounters_Log(EncounterID)
);

CREATE TABLE Procedures (
    ProcedureID VARCHAR(20) PRIMARY KEY,
    EncounterID VARCHAR(20) NOT NULL,
    CPTCode VARCHAR(20),
    ProcedureDescription VARCHAR(255),

    CONSTRAINT fk_procedure_encounter
        FOREIGN KEY (EncounterID)
        REFERENCES Encounters_Log(EncounterID)
);

CREATE TABLE Vitals_Log (
    VitalsID VARCHAR(20) PRIMARY KEY,
    EncounterID VARCHAR(20) NOT NULL,
    SystolicBP INT,
    DiastolicBP INT,
    HeartRate INT,
    TemperatureF DECIMAL(4,1),

    CONSTRAINT fk_vitals_encounter
        FOREIGN KEY (EncounterID)
        REFERENCES Encounters_Log(EncounterID)
);

CREATE TABLE Charges (
    ChargeID VARCHAR(20) PRIMARY KEY,
    EncounterID VARCHAR(20) NOT NULL,
    CPTCode VARCHAR(20),
    ChargeAmount DECIMAL(10,2),

    CONSTRAINT fk_charge_encounter
        FOREIGN KEY (EncounterID)
        REFERENCES Encounters_Log(EncounterID)
);

CREATE TABLE Insurance_Claims (
    ClaimID VARCHAR(20) PRIMARY KEY,
    ChargeID VARCHAR(20) NOT NULL,
    InsuranceProvider VARCHAR(100),
    AmountBilled DECIMAL(10,2),
    AmountPaid DECIMAL(10,2),
    Status VARCHAR(30),

    CONSTRAINT fk_claim_charge
        FOREIGN KEY (ChargeID)
        REFERENCES Charges(ChargeID)
);


CREATE TABLE Medications_Master (
    MedicationID VARCHAR(20) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL
);

CREATE TABLE Pharmacies_Master (
    PharmacyID VARCHAR(20) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL
);

CREATE TABLE Prescriptions (
    PrescriptionID VARCHAR(20) PRIMARY KEY,
    EncounterID VARCHAR(20) NOT NULL,
    MedicationID VARCHAR(20) NOT NULL,
    PharmacyID VARCHAR(20) NOT NULL,
    DatePrescribed DATE,
    Quantity INT,
    Refills INT,

    CONSTRAINT fk_prescription_encounter
        FOREIGN KEY (EncounterID)
        REFERENCES Encounters_Log(EncounterID),

    CONSTRAINT fk_prescription_medication
        FOREIGN KEY (MedicationID)
        REFERENCES Medications_Master(MedicationID),

    CONSTRAINT fk_prescription_pharmacy
        FOREIGN KEY (PharmacyID)
        REFERENCES Pharmacies_Master(PharmacyID)
);

SELECT COUNT(*) FROM Patients;

SELECT COUNT(*) FROM Providers_Master;

SELECT COUNT(*) FROM Facilities_Master;

SELECT COUNT(*) FROM Encounters_Log;
TRUNCATE TABLE Encounters_Log;
SELECT COUNT(*) FROM Encounters_Log;

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE Diagnoses;
TRUNCATE TABLE Procedures;
TRUNCATE TABLE Vitals_Log;
TRUNCATE TABLE Charges;
TRUNCATE TABLE Insurance_Claims;
TRUNCATE TABLE Prescriptions;
TRUNCATE TABLE Encounters_Log;

SET FOREIGN_KEY_CHECKS = 1;

SELECT COUNT(*) FROM Encounters_Log;

SET FOREIGN_KEY_CHECKS = 0;

DELETE FROM vitals_log;
DELETE FROM insurance_claims;
DELETE FROM prescriptions;
DELETE FROM encounters_log;
DELETE FROM diagnoses;
DELETE FROM procedures;
DELETE FROM patient_contacts;
DELETE FROM patients;
DELETE FROM providers_master;
DELETE FROM facilities_master;
DELETE FROM medications_master;
DELETE FROM pharmacies_master;

SET FOREIGN_KEY_CHECKS = 1;

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE vitals_log;
TRUNCATE TABLE insurance_claims;
TRUNCATE TABLE prescriptions;
TRUNCATE TABLE encounters_log;
TRUNCATE TABLE diagnoses;
TRUNCATE TABLE procedures;
TRUNCATE TABLE patient_contacts;
TRUNCATE TABLE patients;
TRUNCATE TABLE providers_master;
TRUNCATE TABLE facilities_master;
TRUNCATE TABLE medications_master;
TRUNCATE TABLE pharmacies_master;

SET FOREIGN_KEY_CHECKS = 1;

SELECT 'patients' AS Table_Name, COUNT(*) AS Records FROM patients
UNION ALL
SELECT 'patient_contacts', COUNT(*) FROM patient_contacts
UNION ALL
SELECT 'providers_master', COUNT(*) FROM providers_master
UNION ALL
SELECT 'facilities_master', COUNT(*) FROM facilities_master
UNION ALL
SELECT 'medications_master', COUNT(*) FROM medications_master
UNION ALL
SELECT 'pharmacies_master', COUNT(*) FROM pharmacies_master
UNION ALL
SELECT 'diagnoses', COUNT(*) FROM diagnoses
UNION ALL
SELECT 'procedures', COUNT(*) FROM procedures
UNION ALL
SELECT 'encounters_log', COUNT(*) FROM encounters_log
UNION ALL
SELECT 'prescriptions', COUNT(*) FROM prescriptions
UNION ALL
SELECT 'insurance_claims', COUNT(*) FROM insurance_claims
UNION ALL
SELECT 'vitals_log', COUNT(*) FROM vitals_log;








