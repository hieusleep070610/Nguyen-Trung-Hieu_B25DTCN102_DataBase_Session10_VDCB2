
USE  patient_db;
Drop Table Patients;
CREATE TABLE Patients (
    Patient_ID INT  PRIMARY KEY auto_increment,
    Full_Name VARCHAR(100),
    Phone VARCHAR(15),
    Age INT,
    Address VARCHAR(100)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('090', LPAD(i,7,'0')),
            FLOOR(RAND()*100),
            'Ho Chi Minh City'
        );
        
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL SeedPatients();

EXPLAIN SELECT *  FROM Patients 
WHERE Phone = '0900000123';

CREATE INDEX idx_phone ON Patients(Phone);
DROP INDEX idx_phone ON Patients;
Error Code: 2013. Lost connection to MySQL server during query
-- em bị lỗi nên không đo đc :( , em chỉ biết là 
-- Có Index
-- Truy vấn nhanh hơn rất nhiều nhưng tốn thêm bộ nhớ