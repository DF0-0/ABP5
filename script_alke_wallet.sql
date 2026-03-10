-- 1. CREACIÓN DE BASE DE DATOS Y TABLAS (DDL)
CREATE DATABASE AlkeWallet;
USE AlkeWallet;

CREATE TABLE Moneda (
    currency_id INT AUTO_INCREMENT PRIMARY KEY,
    currency_name VARCHAR(50) NOT NULL,
    currency_symbol VARCHAR(10) NOT NULL
);

CREATE TABLE Usuario (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo_electronico VARCHAR(100) UNIQUE NOT NULL,
    contrasena VARCHAR(100) NOT NULL,
    saldo DECIMAL(15, 2) DEFAULT 0.00,
    currency_id INT,
    FOREIGN KEY (currency_id) REFERENCES Moneda(currency_id)
);

CREATE TABLE Transaccion (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    sender_user_id INT,
    receiver_user_id INT,
    importe DECIMAL(15, 2) NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_user_id) REFERENCES Usuario(user_id),
    FOREIGN KEY (receiver_user_id) REFERENCES Usuario(user_id)
);

-- 2. INSERCIÓN DE DATOS DE PRUEBA (DML)
INSERT INTO Moneda (currency_name, currency_symbol) VALUES
('Peso Chileno', 'CLP'),
('Dólar Estadounidense', 'USD'),
('Euro', 'EUR');

INSERT INTO Usuario (nombre, correo_electronico, contrasena, saldo, currency_id) VALUES
('Juan Perez', 'juan.perez@mail.com', '123456', 150000.00, 1),
('Ana Lopez', 'ana.lopez@mail.com', 'abcdef', 500.00, 2),
('Carlos Diaz', 'carlos.diaz@mail.com', 'qwerty', 75000.00, 1);

INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe) VALUES
(1, 2, 25000.00),
(3, 1, 15000.00),
(1, 3, 5000.00);

-- 3. CONSULTAS SOLICITADAS EN EL PROYECTO
-- Obtener el nombre de la moneda elegida por un usuario especifico
SELECT u.nombre AS Usuario, m.currency_name AS Moneda_Elegida
FROM Usuario u
JOIN Moneda m ON u.currency_id = m.currency_id
WHERE u.user_id = 1;

-- Obtener todas las transacciones registradas
SELECT * FROM Transaccion;

-- Obtener todas las transacciones realizadas por un usuario especifico
SELECT * FROM Transaccion
WHERE sender_user_id = 1;

-- Sentencia DML para modificar el campo correo electronico de un usuario especifico
UPDATE Usuario
SET correo_electronico = 'juan.nuevo_email@mail.com'
WHERE user_id = 1;

-- Sentencia para eliminar los datos de una transaccion
DELETE FROM Transaccion
WHERE transaction_id = 1;