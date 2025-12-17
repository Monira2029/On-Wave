CREATE DATABASE clickfit;
USE clickfit;
CREATE TABLE users(
userId INT AUTO_INCREMENT PRIMARY KEY,
email VARCHAR(100),
password VARCHAR(100),
type VARCHAR(20),
active BOOLEAN
);
DELIMITER $$
CREATE PROCEDURE addUser(
IN p_email VARCHAR(100),
IN p_password VARCHAR(100),
IN p_type VARCHAR(20),
IN p_active BOOLEAN)
BEGIN
INSERT INTO users(email,password,type,active)
VALUES(p_email,p_password,p_type,p_active);
END$$
DELIMITER ;
CALL addUser('test@clickfit.com','123456','admin',true);
