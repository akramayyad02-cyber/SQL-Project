-- ==========================================
-- Create Database
-- ==========================================


CREATE DATABASE HospitalTrainingDB;
GO

USE HospitalTrainingDB;
GO

-- ==========================================
-- Departments
-- ==========================================

CREATE TABLE Departments
(
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

-- ==========================================
-- Patients
-- ==========================================

CREATE TABLE Patients
(
    PatientID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Gender CHAR(1),
    DateOfBirth DATE,
    Phone VARCHAR(20),
    Email VARCHAR(100),
    City VARCHAR(50),
    RegistrationDate DATE DEFAULT GETDATE()
);


-- ==========================================
-- Doctors
-- ==========================================

CREATE TABLE Doctors
(
    DoctorID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Specialty VARCHAR(100),
    HireDate DATE,
    Phone VARCHAR(20),
    DepartmentID INT ,

    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

-- ==========================================
-- Appointments
-- ==========================================

CREATE TABLE Appointments
(
    AppointmentID INT IDENTITY(1,1) PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    AppointmentDate DATETIME NOT NULL,
    AppointmentStatus VARCHAR(20),
    Notes VARCHAR(500),

    FOREIGN KEY (PatientID)
        REFERENCES Patients(PatientID),

    FOREIGN KEY (DoctorID)
        REFERENCES Doctors(DoctorID)
);

-- ==========================================
-- Treatments
-- ==========================================

CREATE TABLE Treatments
(
    TreatmentID INT IDENTITY(1,1) PRIMARY KEY,
    AppointmentID INT NOT NULL,
    TreatmentName VARCHAR(100),
    Cost DECIMAL(10,2),
    TreatmentDate DATE,

    FOREIGN KEY (AppointmentID)
        REFERENCES Appointments(AppointmentID)
);

-- ==========================================
-- Prescriptions
-- ==========================================

CREATE TABLE Prescriptions
(
    PrescriptionID INT IDENTITY(1,1) PRIMARY KEY,
    AppointmentID INT NOT NULL,
    MedicationName VARCHAR(100),
    Dosage VARCHAR(50),
    DurationDays INT,

    FOREIGN KEY (AppointmentID)
        REFERENCES Appointments(AppointmentID)
);

------------------------------------

INSERT INTO Departments (DepartmentName)
VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics'),
('Dermatology');

SELECT * FROM Departments;

INSERT INTO Doctors
(
    FirstName,
    LastName,
    Specialty,
    HireDate,
    Phone,
    DepartmentID
)
VALUES
('Ahmad','Khalil','Cardiologist','2018-05-01','0799000001',1),
('Sara','Hassan','Neurologist','2019-03-15','0799000002',2),
('Omar','Saleh','Orthopedic Surgeon','2017-09-10','0799000003',3),
('Lina','Naser','Pediatrician','2020-01-05','0799000004',4),
('Yousef','Mahmoud','Dermatologist','2021-07-18','0799000005',5);

SELECT * FROM Doctors;

INSERT INTO Patients
(
    FirstName,
    LastName,
    Gender,
    DateOfBirth,
    Phone,
    Email,
    City,
    RegistrationDate
)
VALUES
('Mohammad','Hamad','M','1990-05-12','0791111111','m.hamad@email.com','Amman','2024-01-01'),
('Alaa','Ali','F','1988-02-20','0791111112','alaa@email.com','Zarqa','2024-01-10'),
('Khaled','Ahmad','M','1995-08-10','0791111113','khaled@email.com','Irbid','2024-01-15'),
('Rania','Samir','F','1992-11-01','0791111114','rania@email.com','Amman','2024-02-01'),
('Yazan','Nabil','M','1985-06-14','0791111115','yazan@email.com','Aqaba','2024-02-05'),
('Hiba','Khalaf','F','1998-09-22','0791111116','hiba@email.com','Salt','2024-02-10'),
('Tariq','Odeh','M','1979-03-15','0791111117','tariq@email.com','Madaba','2024-03-01'),
('Dana','Yousef','F','1997-12-05','0791111118','dana@email.com','Amman','2024-03-10');

SELECT * FROM Patients;

INSERT INTO Appointments
(
    PatientID,
    DoctorID,
    AppointmentDate,
    AppointmentStatus,
    Notes
)
VALUES
(1,1,'2025-01-05 10:00','Completed','Heart Checkup'),
(1,1,'2025-02-10 11:00','Completed','Follow Up'),
(2,2,'2025-01-08 09:00','Completed','Migraine'),
(3,3,'2025-01-15 13:00','Completed','Knee Pain'),
(4,4,'2025-01-20 15:00','Completed','Child Vaccination'),
(5,5,'2025-02-01 14:00','Completed','Skin Rash'),
(6,2,'2025-02-12 09:30','Completed','Headache'),
(7,1,'2025-02-15 08:30','Completed','Blood Pressure'),
(8,3,'2025-03-01 16:00','Completed','Back Pain'),
(1,1,'2025-03-10 12:00','Scheduled','Routine Visit');

SELECT * FROM Appointments;

INSERT INTO Treatments
(
    AppointmentID,
    TreatmentName,
    Cost,
    TreatmentDate
)
VALUES
(1,'ECG',75,'2025-01-05'),
(1,'Blood Test',25,'2025-01-05'),
(2,'ECG Follow-up',50,'2025-02-10'),
(3,'Brain Scan',300,'2025-01-08'),
(4,'X-Ray',120,'2025-01-15'),
(5,'Vaccination',60,'2025-01-20'),
(6,'Skin Treatment',90,'2025-02-01'),
(7,'Neurological Exam',150,'2025-02-12'),
(8,'Blood Pressure Assessment',40,'2025-02-15'),
(9,'Physical Therapy',200,'2025-03-01');

SELECT * FROM Treatments;

INSERT INTO Prescriptions
(
    AppointmentID,
    MedicationName,
    Dosage,
    DurationDays
)
VALUES
(1,'Aspirin','100mg',30),
(2,'Aspirin','100mg',60),
(3,'Sumatriptan','50mg',14),
(4,'Pain Reliever','500mg',10),
(5,'Vitamin D','1000IU',30),
(6,'Skin Cream','Apply Twice Daily',21),
(7,'Ibuprofen','400mg',7),
(8,'Amlodipine','5mg',90),
(9,'Muscle Relaxant','10mg',14);

SELECT * FROM Prescriptions;

------------ Q1)

SELECT 
p.patientID,
P.FirstName,
App.DoctorID
FROM Appointments App
JOIN Patients P
ON App.PatientID = P.PatientID
GROUP by P.PatientID , P.FirstName , App.DoctorID
HAVING COUNT (DISTINCT App.DoctorID) > 1 ; -- Answer = noone 



SELECT 
    PatientID ,
     COUNT(DISTINCT DoctorID) AS Doc -- To make sure that noone of the patient went to a diff Doc
     FROM Appointments app
     GROUP BY PatientID;
     
     ---------- Q2)

     SELECT TOP 1
     D.DoctorID,
     D.FirstName,
     T.TreatmentName,
          AVG(T.Cost) as Average 
     FROM Doctors D
          JOIN Appointments App
     ON  D.DoctorID = App.DoctorID
          JOIN Treatments T
     ON App.AppointmentID = T.AppointmentID
               GROUP BY D.DoctorID, D.FirstName, T.TreatmentName
                         ORDER BY Average DESC; -- Q2

---------- Q3)

WITH PatientSpending AS
(
    SELECT
        P.PatientID,
        P.FirstName,
        P.LastName,
        COALESCE(SUM(T.Cost), 0) AS TotalSpending
    FROM Patients P
    LEFT JOIN Appointments A
        ON P.PatientID = A.PatientID
    LEFT JOIN Treatments T
        ON A.AppointmentID = T.AppointmentID
    GROUP BY
        P.PatientID,
        P.FirstName,
        P.LastName
)

SELECT *
FROM PatientSpending
WHERE TotalSpending >
(
    SELECT AVG(TotalSpending)
    FROM PatientSpending
);

----------Q4)

WITH DoctorAppointments AS
(
    SELECT
        D.DoctorID,
        D.FirstName,
        D.LastName,
        COUNT(A.AppointmentID) AS TotalAppointments
    FROM Doctors D
    LEFT JOIN Appointments A
        ON D.DoctorID = A.DoctorID
    GROUP BY
        D.DoctorID,
        D.FirstName,
        D.LastName
)

SELECT *
FROM DoctorAppointments
WHERE TotalAppointments >
(
    SELECT AVG(CAST(TotalAppointments AS DECIMAL(10,2)))
    FROM DoctorAppointments
);

----------Q5)


WITH MonthlyAppointments AS
(
    SELECT
        YEAR(AppointmentDate) AS AppointmentYear,
        MONTH(AppointmentDate) AS AppointmentMonth,
        COUNT(AppointmentID) AS TotalAppointments
    FROM Appointments
    GROUP BY
        YEAR(AppointmentDate),
        MONTH(AppointmentDate)
)

SELECT TOP 1 *
FROM MonthlyAppointments
ORDER BY
    TotalAppointments DESC,
    AppointmentYear,
    AppointmentMonth;

    --- January and February have the same number of appointments, The query shows January if there was a tie :) 


    ----------Q6)


    SELECT
    P.PatientID,
    P.FirstName,
    P.LastName,
    T.TreatmentName,
    T.Cost AS TreatmentCost,
    AVG(T.Cost) OVER
    (
        PARTITION BY P.PatientID
    ) AS AverageTreatmentCost
FROM Patients P
JOIN Appointments A
    ON P.PatientID = A.PatientID
JOIN Treatments T
    ON A.AppointmentID = T.AppointmentID;

    ----------Q7)

    SELECT
    P.PatientID,
    P.FirstName,
    P.LastName,
    A.AppointmentDate,
    LAG(A.AppointmentDate) OVER
    (
        PARTITION BY P.PatientID
        ORDER BY A.AppointmentDate
    ) AS PreviousAppointmentDate
FROM Patients P
JOIN Appointments A
    ON P.PatientID = A.PatientID;

       ----------Q8)

       SELECT
    P.PatientID,
    P.FirstName,
    P.LastName,
    A.AppointmentDate,
    LEAD(A.AppointmentDate) OVER
    (
        PARTITION BY P.PatientID
        ORDER BY A.AppointmentDate
    ) AS NextAppointmentDate
FROM Patients P
JOIN Appointments A
    ON P.PatientID = A.PatientID;


    ----------Q9)

    WITH FirstAppointments AS
(
    SELECT
        P.PatientID,
        P.FirstName,
        P.LastName,
        A.AppointmentID,
        A.AppointmentDate,
        ROW_NUMBER() OVER
        (
            PARTITION BY P.PatientID
            ORDER BY A.AppointmentDate
        ) AS RowNum
    FROM Patients P
    JOIN Appointments A
        ON P.PatientID = A.PatientID
)

SELECT *
FROM FirstAppointments
WHERE RowNum = 1;

----------Q10)

WITH PatientSpending AS
(
    SELECT
        P.PatientID,
        P.FirstName,
        P.LastName,
        COALESCE(SUM(T.Cost), 0) AS TotalSpending
    FROM Patients P
    LEFT JOIN Appointments A
        ON P.PatientID = A.PatientID
    LEFT JOIN Treatments T
        ON A.AppointmentID = T.AppointmentID
    GROUP BY
        P.PatientID,
        P.FirstName,
        P.LastName
)

SELECT
    PatientID,
    FirstName,
    LastName,
    TotalSpending,
    SUM(TotalSpending) OVER () AS TotalHospitalRevenue,
    TotalSpending * 100.0 /
    NULLIF(SUM(TotalSpending) OVER (), 0) AS RevenuePercentage
FROM PatientSpending;


----------Q11)

WITH PatientSpending AS
(
    SELECT
        P.PatientID,
        P.FirstName,
        P.LastName,
        COALESCE(SUM(T.Cost), 0) AS TotalSpending
    FROM Patients P
    LEFT JOIN Appointments A
        ON P.PatientID = A.PatientID
    LEFT JOIN Treatments T
        ON A.AppointmentID = T.AppointmentID
    GROUP BY
        P.PatientID,
        P.FirstName,
        P.LastName
)

SELECT
    DENSE_RANK() OVER
    (
        ORDER BY TotalSpending DESC
    ) AS SpendingRank,

    FirstName + ' ' + LastName AS PatientName,

    TotalSpending,

    TotalSpending * 100.0 /
    NULLIF(SUM(TotalSpending) OVER (), 0)
    AS PercentageOfTotalRevenue

FROM PatientSpending
ORDER BY TotalSpending DESC;



----------Q12)


WITH PatientSpending AS
(
    SELECT
        P.PatientID,
        P.FirstName,
        P.LastName,
        COUNT(DISTINCT A.AppointmentID) AS TotalVisits,
        COALESCE(SUM(T.Cost), 0) AS TotalSpending
    FROM Patients P
    LEFT JOIN Appointments A
        ON P.PatientID = A.PatientID
    LEFT JOIN Treatments T
        ON A.AppointmentID = T.AppointmentID
    GROUP BY
        P.PatientID,
        P.FirstName,
        P.LastName
)

SELECT *
FROM PatientSpending
WHERE TotalVisits >= 3
AND TotalSpending >
(
    SELECT AVG(TotalSpending)
    FROM PatientSpending
);


----------Q13)


WITH DoctorStats AS
(
    SELECT
        D.DoctorID,
        D.FirstName,
        D.LastName,
        COUNT(DISTINCT A.PatientID) AS NumberOfPatients,
        COUNT(DISTINCT A.AppointmentID) AS NumberOfAppointments,
        COALESCE(SUM(T.Cost), 0) AS RevenueGenerated
    FROM Doctors D
    LEFT JOIN Appointments A
        ON D.DoctorID = A.DoctorID
    LEFT JOIN Treatments T
        ON A.AppointmentID = T.AppointmentID
    GROUP BY
        D.DoctorID,
        D.FirstName,
        D.LastName
)

SELECT
    FirstName + ' ' + LastName AS Doctor,

    NumberOfPatients,

    NumberOfAppointments,

    RevenueGenerated,

    DENSE_RANK() OVER
    (
        ORDER BY RevenueGenerated DESC
    ) AS RevenueRank

FROM DoctorStats
ORDER BY RevenueRank;


----------Q14)


WITH DoctorRevenue AS
(
    SELECT
        DP.DepartmentID,
        DP.DepartmentName,
        D.DoctorID,
        D.FirstName,
        D.LastName,
        COALESCE(SUM(T.Cost), 0) AS Revenue
    FROM Departments DP
    JOIN Doctors D
        ON DP.DepartmentID = D.DepartmentID
    LEFT JOIN Appointments A
        ON D.DoctorID = A.DoctorID
    LEFT JOIN Treatments T
        ON A.AppointmentID = T.AppointmentID
    GROUP BY
        DP.DepartmentID,
        DP.DepartmentName,
        D.DoctorID,
        D.FirstName,
        D.LastName
),

RankedDoctors AS
(
    SELECT
        *,
        ROW_NUMBER() OVER
        (
            PARTITION BY DepartmentID
            ORDER BY Revenue DESC
        ) AS RowNum
    FROM DoctorRevenue
)

SELECT
    DepartmentName,
    FirstName + ' ' + LastName AS TopDoctor,
    Revenue AS RevenueAmount
FROM RankedDoctors
WHERE RowNum = 1;


----------Q15)


WITH PatientVisits AS
(
    SELECT
        PatientID,
        COUNT(AppointmentID) AS TotalVisits
    FROM Appointments
    GROUP BY PatientID
),

PatientTreatments AS
(
    SELECT
        A.PatientID,
        COUNT(T.TreatmentID) AS TotalTreatments,
        COALESCE(SUM(T.Cost), 0) AS TotalSpending
    FROM Appointments A
    LEFT JOIN Treatments T
        ON A.AppointmentID = T.AppointmentID
    GROUP BY A.PatientID
),

PatientPrescriptions AS
(
    SELECT
        A.PatientID,
        COUNT(PRE.PrescriptionID) AS TotalPrescriptions
    FROM Appointments A
    LEFT JOIN Prescriptions PRE
        ON A.AppointmentID = PRE.AppointmentID
    GROUP BY A.PatientID
)

SELECT
    P.PatientID,
    P.FirstName,
    P.LastName,

    COALESCE(V.TotalVisits, 0) AS TotalVisits,

    COALESCE(T.TotalTreatments, 0) AS TotalTreatments,

    COALESCE(PR.TotalPrescriptions, 0) AS TotalPrescriptions,

    COALESCE(T.TotalSpending, 0) AS TotalSpending

FROM Patients P

LEFT JOIN PatientVisits V
    ON P.PatientID = V.PatientID

LEFT JOIN PatientTreatments T
    ON P.PatientID = T.PatientID

LEFT JOIN PatientPrescriptions PR
    ON P.PatientID = PR.PatientID;


    ----------Q16)


SELECT

    (SELECT COUNT(*)
     FROM Patients) AS TotalPatients,

    (SELECT COUNT(*)
     FROM Doctors) AS TotalDoctors,

    (SELECT COUNT(*)
     FROM Appointments) AS TotalAppointments,

    (SELECT COUNT(*)
     FROM Treatments) AS TotalTreatments,

    (SELECT COALESCE(SUM(Cost), 0)
     FROM Treatments) AS TotalRevenue,

    (SELECT COALESCE(SUM(Cost), 0)
     FROM Treatments) * 1.0 /

    NULLIF(
        (SELECT COUNT(*)
         FROM Patients), 0
    ) AS AverageRevenuePerPatient;