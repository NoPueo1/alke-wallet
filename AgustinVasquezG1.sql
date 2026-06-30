-- Creación de la base de datos
CREATE DATABASE AlkeWallet;
USE AlkeWallet;


-- Creación de las tablas principales (DDL)

-- Tabla Moneda
CREATE TABLE Moneda (
    currency_id INT AUTO_INCREMENT,
    currency_name VARCHAR(50) NOT NULL,
    currency_symbol VARCHAR(10) NOT NULL,
    CONSTRAINT PK_Moneda PRIMARY KEY (currency_id)
);

-- Tabla Usuario
CREATE TABLE Usuario (
    user_id INT AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    correo_electronico VARCHAR(100) NOT NULL UNIQUE,
    contrasenia VARCHAR(255) NOT NULL,
    saldo DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT PK_Usuario PRIMARY KEY (user_id)
);

-- Tabla Transaccion
CREATE TABLE Transaccion (
    transaction_id INT AUTO_INCREMENT,
    sender_user_id INT NOT NULL,
    receiver_user_id INT NOT NULL,
    currency_id INT NOT NULL,
    importe DECIMAL(15, 2) NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_Transaccion PRIMARY KEY (transaction_id),
    CONSTRAINT FK_Sender FOREIGN KEY (sender_user_id) REFERENCES Usuario(user_id),
    CONSTRAINT FK_Receiver FOREIGN KEY (receiver_user_id) REFERENCES Usuario(user_id),
    CONSTRAINT FK_Currency FOREIGN KEY (currency_id) REFERENCES Moneda(currency_id)
);


-- Modificación de la tabla usuario (Tarea Plus)
ALTER TABLE Usuario ADD COLUMN fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP;


-- Inserción de datos de prueba (DML)

-- Insertar Monedas
INSERT INTO Moneda (currency_name, currency_symbol) VALUES 
('Peso Chileno', 'CLP'),
('Dólar Estadounidense', 'USD'),
('Euro', 'EUR');

-- Insertar Usuarios
INSERT INTO Usuario (nombre, correo_electronico, contrasenia, saldo) VALUES 
('Agustin Vasquez', 'agustin@mail.com', 'pass123', 500000.00),
('Javiera Silva', 'javi@mail.com', 'javi456', 350000.00),
('Carlos Mendoza', 'carlos@mail.com', 'carlos789', 120000.00);


-- Simulación de transferencia y actualización de saldos (Bloque Transaccional)
START TRANSACTION;

-- Registrar el envío de dinero
INSERT INTO Transaccion (sender_user_id, receiver_user_id, currency_id, importe) 
VALUES (1, 2, 1, 50000.00);

-- Descontar el saldo al emisor (Agustín)
UPDATE Usuario SET saldo = saldo - 50000.00 WHERE user_id = 1;

-- Sumar el saldo al receptor (Javiera)
UPDATE Usuario SET saldo = saldo + 50000.00 WHERE user_id = 2;

COMMIT;


-- Consultas solicitadas

-- 1. Moneda elegida por un usuario específico
SELECT u.nombre, m.currency_name 
FROM Transaccion t
INNER JOIN Usuario u ON t.sender_user_id = u.user_id
INNER JOIN Moneda m ON t.currency_id = m.currency_id
WHERE u.user_id = 1;

-- 2. Obtener todas las transacciones registradas
SELECT * FROM Transaccion;

-- 3. Obtener todas las transacciones de un usuario específico
SELECT * FROM Transaccion 
WHERE sender_user_id = 1 OR receiver_user_id = 1;

-- 4. Modificar el correo electrónico de un usuario
UPDATE Usuario 
SET correo_electronico = 'agustin.nuevo@mail.com' 
WHERE user_id = 1;

-- 5. Eliminar una transacción
DELETE FROM Transaccion 
WHERE transaction_id = 1;


-- Creación de la vista (Tarea Plus)
CREATE VIEW TopUsuariosSaldo AS 
SELECT nombre, saldo 
FROM Usuario 
ORDER BY saldo DESC 
LIMIT 5;

-- Consulta para visualizar la vista creada
SELECT * FROM TopUsuariosSaldo;