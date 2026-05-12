CREATE DATABASE IF NOT EXISTS bai_02_ss10;
USE bai_02_ss10;

CREATE TABLE Patients (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(255),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    TRUNCATE TABLE Patients; 
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL SeedPatients();

SELECT * FROM Patients WHERE Phone = '090450000';
EXPLAIN SELECT * FROM Patients WHERE Phone = '090450000';

CREATE INDEX idx_phone ON Patients(Phone);

SELECT * FROM Patients WHERE Phone = '090450000';
EXPLAIN SELECT * FROM Patients WHERE Phone = '090450000';

DELIMITER //
CREATE PROCEDURE TestInsertPerformance()
BEGIN
    DECLARE i INT DEFAULT 1;
    SET @start_time = NOW(6);
    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES ('New Patient', CONCAT('091', i), 30, 'Test City');
        SET i = i + 1;
    END WHILE;
    SET @end_time = NOW(6);
    SELECT TIMEDIFF(@end_time, @start_time) AS ExecutionTime;
END //
DELIMITER ;
CALL TestInsertPerformance();
DROP INDEX idx_phone ON Patients;
CALL TestInsertPerformance();
