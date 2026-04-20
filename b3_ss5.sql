CREATE DATABASE driver_db;
USE driver_db;

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(100),
    status VARCHAR(50),
    trust_score INT,
    distance_km DECIMAL(5,2)
);
INSERT INTO Drivers (driver_name, status, trust_score, distance_km) VALUES
('Anh A', 'AVAILABLE', 90, 1.5),
('Anh B', 'AVAILABLE', 85, 2.0),
('Anh C', 'BUSY', 95, 1.0);

SELECT 
    driver_id,
    driver_name,
    status,
    trust_score,
    distance_km
FROM Drivers
WHERE 
    status = 'AVAILABLE'
    AND trust_score >= 80
ORDER BY 
    distance_km ASC,
    trust_score DESC;