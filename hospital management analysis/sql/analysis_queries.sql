USE hospital_management_analytics;

-- ==========================================================
-- Query 1 : Total Registered Patients
-- ==========================================================

SELECT COUNT(*) AS TotalPatients
FROM patients;

-- ==========================================================
-- Query 2 : Total Hospital Encounters
-- ==========================================================

SELECT COUNT(*) AS TotalEncounters
FROM encounters_log;

-- ==========================================================
-- Query 3 : Total Healthcare Providers
-- ==========================================================

SELECT COUNT(*) AS TotalProviders
FROM providers_master;

-- ==========================================================
-- Query 4 : Total Healthcare Facilities
-- ==========================================================

SELECT COUNT(*) AS TotalFacilities
FROM facilities_master;

-- ==========================================================
-- Query 5 : Total Prescriptions
-- ==========================================================

SELECT COUNT(*) AS TotalPrescriptions
FROM prescriptions;

-- ==========================================================
-- Query 6 : Total Insurance Claims
-- ==========================================================

SELECT COUNT(*) AS TotalClaims
FROM insurance_claims;

-- ==========================================================
-- Query 7 : Gender Distribution
-- ==========================================================

SELECT
    Gender,
    COUNT(*) AS PatientCount
FROM patients
GROUP BY Gender
ORDER BY PatientCount DESC;

-- ==========================================================
-- Query 8 : Blood Group Distribution
-- ==========================================================

SELECT
    BloodType,
    COUNT(*) AS PatientCount
FROM patients
GROUP BY BloodType
ORDER BY PatientCount DESC;

-- ==========================================================
-- Query 9 : Encounter Type Distribution
-- ==========================================================

SELECT
    EncounterType,
    COUNT(*) AS TotalEncounters
FROM encounters_log
GROUP BY EncounterType
ORDER BY TotalEncounters DESC;

-- ==========================================================
-- Query 10 : Insurance Claim Status Distribution
-- ==========================================================

SELECT
    Status,
    COUNT(*) AS TotalClaims
FROM insurance_claims
GROUP BY Status
ORDER BY TotalClaims DESC;

-- ==========================================================
-- Query 11 : Patients by City
-- ==========================================================

-- ===============================================
-- Query 11 : Patients with Email
-- ===============================================

SELECT
    CASE
        WHEN Email IS NULL OR Email = '' THEN 'No Email'
        ELSE 'Has Email'
    END AS EmailStatus,
    COUNT(*) AS TotalPatients
FROM patient_contacts
GROUP BY EmailStatus;

DESCRIBE patient_contacts;

-- ==========================================================
-- Query 12 : Providers by Specialty
-- ==========================================================

SELECT
    Specialty,
    COUNT(*) AS TotalProviders
FROM providers_master
GROUP BY Specialty
ORDER BY TotalProviders DESC;


-- ===============================================
-- Query 13 : Total Encounters per Facility
-- ===============================================

SELECT
    f.Name AS FacilityName,
    COUNT(*) AS TotalEncounters
FROM encounters_log e
JOIN facilities_master f
    ON e.FacilityID = f.FacilityID
GROUP BY f.Name
ORDER BY TotalEncounters DESC;

DESCRIBE facilities_master;

-- ==========================================================
-- Query 14 : Total Encounters per Provider
-- ==========================================================

-- ===============================================
-- Query 14 : Total Encounters per Provider
-- ===============================================

SELECT
    p.FullName AS ProviderName,
    COUNT(*) AS TotalEncounters
FROM encounters_log e
JOIN providers_master p
    ON e.ProviderID = p.ProviderID
GROUP BY p.FullName
ORDER BY TotalEncounters DESC;

DESCRIBE providers_master;

-- ===============================================
-- Query 15 : Most Prescribed Medicines
-- ===============================================

SELECT
    m.Name AS MedicationName,
    COUNT(*) AS TimesPrescribed
FROM prescriptions p
JOIN medications_master m
    ON p.MedicationID = m.MedicationID
GROUP BY m.Name
ORDER BY TimesPrescribed DESC;

DESCRIBE medications_master;

-- ===============================================
-- Query 16 : Pharmacy-wise Prescription Count
-- ===============================================

SELECT
    ph.Name AS PharmacyName,
    COUNT(*) AS TotalPrescriptions
FROM prescriptions p
JOIN pharmacies_master ph
    ON p.PharmacyID = ph.PharmacyID
GROUP BY ph.Name
ORDER BY TotalPrescriptions DESC;

-- ===============================================
-- Query 17 : Average Medicine Quantity
-- ===============================================

SELECT
    ROUND(AVG(Quantity),2) AS AverageQuantity
FROM prescriptions;

-- ===============================================
-- Query 18 : Total Refills
-- ===============================================

SELECT
    SUM(Refills) AS TotalRefills
FROM prescriptions;

-- ===============================================
-- Query 19 : Encounter Types
-- ===============================================

SELECT
    EncounterType,
    COUNT(*) AS TotalEncounters
FROM encounters_log
GROUP BY EncounterType
ORDER BY TotalEncounters DESC;

-- ===============================================
-- Query 20 : Encounters by Year
-- ===============================================

SELECT
    YEAR(EncounterDate) AS Year,
    COUNT(*) AS TotalEncounters
FROM encounters_log
GROUP BY YEAR(EncounterDate)
ORDER BY Year;

-- ================================================
-- Query 21 : Most Common Diagnoses
-- ================================================

SELECT
    DiagnosisDescription,
    COUNT(*) AS TotalCases
FROM diagnoses
GROUP BY DiagnosisDescription
ORDER BY TotalCases DESC;

DESCRIBE diagnoses;

-- ================================================
-- Query 22 : Most Common Procedures
-- ================================================

SELECT
    ProcedureDescription,
    COUNT(*) AS TotalPerformed
FROM procedures
GROUP BY ProcedureDescription
ORDER BY TotalPerformed DESC;

DESCRIBE procedures;

-- ===============================================
-- Query 23 : Average Patient Age
-- ===============================================

SELECT
    ROUND(AVG(TIMESTAMPDIFF(YEAR, DateOfBirth, CURDATE())),1) AS AverageAge
FROM patients;

-- ===============================================
-- Query 24 : Blood Group Distribution
-- ===============================================

SELECT
    BloodType,
    COUNT(*) AS TotalPatients
FROM patients
GROUP BY BloodType
ORDER BY TotalPatients DESC;

-- ===============================================
-- Query 25 : Gender Distribution
-- ===============================================

SELECT
    Gender,
    COUNT(*) AS TotalPatients
FROM patients
GROUP BY Gender
ORDER BY TotalPatients DESC;

-- ==========================================================
-- Query 26 : Average Patient Age
-- Purpose : Calculate the average age of all patients
-- ==========================================================

SELECT
    ROUND(AVG(TIMESTAMPDIFF(YEAR, DateOfBirth, CURDATE())), 2) AS AverageAge
FROM patients;


-- ==========================================================
-- Query 27 : Gender Distribution
-- Purpose : Count total patients by gender
-- ==========================================================

SELECT
    Gender,
    COUNT(*) AS TotalPatients
FROM patients
GROUP BY Gender
ORDER BY TotalPatients DESC;


-- ==========================================================
-- Query 28 : Patients with Multiple Encounters
-- Purpose : Identify patients who visited more than once
-- ==========================================================

SELECT
    PatientID,
    COUNT(*) AS TotalEncounters
FROM encounters_log
GROUP BY PatientID
HAVING COUNT(*) > 1
ORDER BY TotalEncounters DESC;


-- ==========================================================
-- Query 29 : Top 10 Frequent Patients
-- Purpose : Find patients with the highest number of hospital visits
-- ==========================================================

SELECT
    p.PatientID,
    p.FullName,
    COUNT(e.EncounterID) AS Visits
FROM patients p
JOIN encounters_log e
    ON p.PatientID = e.PatientID
GROUP BY
    p.PatientID,
    p.FullName
ORDER BY Visits DESC
LIMIT 10;
describe patients;


-- ==========================================================
-- Query 30 : Average Visits Per Patient
-- Purpose : Calculate average number of encounters per patient
-- ==========================================================

SELECT
    ROUND(
        COUNT(*) /
        (SELECT COUNT(*) FROM patients),
    2) AS AvgVisitsPerPatient
FROM encounters_log;


-- ==========================================================
-- Query 31 : Monthly Encounter Trend
-- Purpose : Count hospital encounters month-wise
-- ==========================================================

SELECT
    MONTHNAME(EncounterDate) AS Month,
    COUNT(*) AS TotalEncounters
FROM encounters_log
GROUP BY
    MONTH(EncounterDate),
    MONTHNAME(EncounterDate)
ORDER BY MONTH(EncounterDate);


-- ==========================================================
-- Query 32 : Average Insurance Amount Paid
-- Purpose : Calculate average insurance payment amount
-- ==========================================================

SELECT
    ROUND(AVG(AmountPaid), 2) AS AveragePaid
FROM insurance_claims;


-- ==========================================================
-- Query 33 : Total Hospital Revenue
-- Purpose : Calculate total billed revenue
-- ==========================================================

SELECT
    ROUND(SUM(AmountBilled), 2) AS TotalRevenue
FROM insurance_claims;


-- ==========================================================
-- Query 34 : Outstanding Insurance Amount
-- Purpose : Calculate unpaid insurance balance
-- ==========================================================

SELECT
    ROUND(SUM(AmountBilled - AmountPaid), 2) AS OutstandingAmount
FROM insurance_claims;


-- ==========================================================
-- Query 35 : Insurance Claim Approval Rate
-- Purpose : Calculate percentage of claims marked as Paid
-- ==========================================================

SELECT
    ROUND(
        SUM(
            CASE
                WHEN Status = 'Paid' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
    2) AS ApprovalPercentage
FROM insurance_claims;

-- ==========================================================
-- Query 36 : Top 10 Highest Insurance Claims
-- Purpose : Find the highest billed insurance claims
-- ==========================================================

SELECT
    ClaimID,
    InsuranceProvider,
    AmountBilled,
    AmountPaid
FROM insurance_claims
ORDER BY AmountBilled DESC
LIMIT 10;


-- ==========================================================
-- Query 37 : Insurance Provider Performance
-- Purpose : Compare total billed amount by insurance provider
-- ==========================================================

SELECT
    InsuranceProvider,
    COUNT(*) AS TotalClaims,
    ROUND(SUM(AmountBilled),2) AS TotalBilled
FROM insurance_claims
GROUP BY InsuranceProvider
ORDER BY TotalBilled DESC;


-- ==========================================================
-- Query 38 : Average Amount Paid by Insurance Provider
-- Purpose : Compare average paid amount
-- ==========================================================

SELECT
    InsuranceProvider,
    ROUND(AVG(AmountPaid),2) AS AveragePaid
FROM insurance_claims
GROUP BY InsuranceProvider
ORDER BY AveragePaid DESC;


-- ==========================================================
-- Query 39 : Encounter Count by Provider
-- Purpose : Find busiest healthcare providers
-- ==========================================================

SELECT
    p.FullName,
    COUNT(*) AS TotalEncounters
FROM encounters_log e
JOIN providers_master p
ON e.ProviderID = p.ProviderID
GROUP BY p.FullName
ORDER BY TotalEncounters DESC;


-- ==========================================================
-- Query 40 : Encounter Count by Facility
-- Purpose : Compare workload across facilities
-- ==========================================================

SELECT
    f.Name AS FacilityName,
    COUNT(*) AS TotalEncounters
FROM encounters_log e
JOIN facilities_master f
ON e.FacilityID = f.FacilityID
GROUP BY f.Name
ORDER BY TotalEncounters DESC;


-- ==========================================================
-- Query 41 : Top Diagnosis Codes
-- Purpose : Find most frequently diagnosed ICD-10 codes
-- ==========================================================

SELECT
    ICD10Code,
    COUNT(*) AS TotalCases
FROM diagnoses
GROUP BY ICD10Code
ORDER BY TotalCases DESC;


-- ==========================================================
-- Query 42 : Top Procedure Codes
-- Purpose : Find most commonly performed CPT procedures
-- ==========================================================

SELECT
    CPTCode,
    COUNT(*) AS TotalProcedures
FROM procedures
GROUP BY CPTCode
ORDER BY TotalProcedures DESC;


-- ==========================================================
-- Query 43 : Average Quantity Prescribed
-- Purpose : Calculate average medicine quantity prescribed
-- ==========================================================

SELECT
    ROUND(AVG(Quantity),2) AS AverageQuantity
FROM prescriptions;


-- ==========================================================
-- Query 44 : Pharmacy Usage
-- Purpose : Compare prescription counts across pharmacies
-- ==========================================================

SELECT
    PharmacyID,
    COUNT(*) AS TotalPrescriptions
FROM prescriptions
GROUP BY PharmacyID
ORDER BY TotalPrescriptions DESC;


-- ==========================================================
-- Query 45 : Average Heart Rate
-- Purpose : Calculate average recorded heart rate
-- ==========================================================

SELECT
    ROUND(AVG(HeartRate),2) AS AverageHeartRate
FROM vitals_log;


-- ==========================================================
-- ==========================================================
-- Query 46 : Average Body Temperature
-- Purpose : Calculate average patient temperature
-- ==========================================================

SELECT
    ROUND(AVG(TemperatureF),2) AS AverageTemperatureF
FROM vitals_log;

describe vitals_log;

-- ==========================================================
-- Query 47 : Average Blood Pressure
-- Purpose : Calculate average systolic and diastolic BP
-- ==========================================================

SELECT
    ROUND(AVG(SystolicBP),2) AS AvgSystolicBP,
    ROUND(AVG(DiastolicBP),2) AS AvgDiastolicBP
FROM vitals_log;


-- ==========================================================
-- Query 48 : Average BMI
-- Purpose : Calculate average BMI of all recorded vitals
-- ==========================================================

SELECT
    ROUND(AVG(BMI),2) AS AverageBMI
FROM vitals_log;


-- ==========================================================
-- Query 49 : Total Prescriptions by Medication
-- Purpose : Find most prescribed medications
-- ==========================================================

SELECT
    m.Name AS Medication,
    COUNT(*) AS TotalPrescriptions
FROM prescriptions p
JOIN medications_master m
ON p.MedicationID = m.MedicationID
GROUP BY m.Name
ORDER BY TotalPrescriptions DESC;


-- ==========================================================
-- Query 50 : Overall Hospital Summary
-- Purpose : Display key hospital KPIs
-- ==========================================================

SELECT
    (SELECT COUNT(*) FROM patients) AS TotalPatients,
    (SELECT COUNT(*) FROM encounters_log) AS TotalEncounters,
    (SELECT COUNT(*) FROM providers_master) AS TotalProviders,
    (SELECT COUNT(*) FROM diagnoses) AS TotalDiagnoses,
    (SELECT COUNT(*) FROM procedures) AS TotalProcedures,
    (SELECT COUNT(*) FROM prescriptions) AS TotalPrescriptions,
    (SELECT ROUND(SUM(AmountBilled),2) FROM insurance_claims) AS TotalRevenue;