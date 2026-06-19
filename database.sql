CREATE DATABASE Hospital;
USE Hospital;


CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100),
    Age INT
);

CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Specialty VARCHAR(100)
);

CREATE TABLE Appointments (
    AppID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    Date DATE,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

INSERT INTO Patients VALUES (1, 'Ahmed', 25);
INSERT INTO Patients VALUES (2, 'Sara', 30);
INSERT INTO Patients VALUES (3, 'Mohamed', 40);

INSERT INTO Doctors VALUES (1, 'Dr Ali', 'Cardiology');
INSERT INTO Doctors VALUES (2, 'Dr Omar', 'Dentist');
INSERT INTO Doctors VALUES (3, 'Dr Mona', 'Pediatrics');


SELECT * FROM Patients;
SELECT * FROM Doctors;


UPDATE Patients
SET Age = 26
WHERE PatientID = 1;


DELETE FROM Doctors
WHERE DoctorID = 3;