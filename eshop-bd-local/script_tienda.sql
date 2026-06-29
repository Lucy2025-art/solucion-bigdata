-- Crear la base de datos
CREATE DATABASE TiendaOnline;
GO

-- Usar la base de datos
USE TiendaOnline;
GO

-- Crear la tabla de clientes
CREATE TABLE Clientes (
    ClienteID INT PRIMARY KEY,
    Nombre NVARCHAR(50),
    Apellido NVARCHAR(50),
    Email NVARCHAR(100),
    Telefono NVARCHAR(20)
);

-- Insertar datos de ejemplo en la tabla de clientes
INSERT INTO Clientes (ClienteID, Nombre, Apellido, Email, Telefono)
VALUES
(1, 'Juan', 'Pérez', 'juan@example.com', '123456789'),
(2, 'María', 'González', 'maria@example.com', '987654321'),
(3, 'Pedro', 'Sánchez', 'pedro@example.com', '456789123');

-- Crear la tabla de productos
CREATE TABLE Productos (
    ProductoID INT PRIMARY KEY,
    Nombre NVARCHAR(100),
    Precio DECIMAL(10, 2),
    Stock INT
);

-- Insertar datos de ejemplo en la tabla de productos
INSERT INTO Productos (ProductoID, Nombre, Precio, Stock)
VALUES
(101, 'Camisa', 25.99, 50),
(102, 'Pantalón', 39.99, 30),
(103, 'Zapatos', 49.99, 20);

-- Crear la tabla de ventas
CREATE TABLE Ventas (
    VentaID INT PRIMARY KEY,
    ClienteID INT,
    ProductoID INT,
    FechaVenta DATE,
    Cantidad INT,
    TotalVenta DECIMAL (10, 2),
    FOREIGN KEY (ClienteID) REFERENCES Clientes (ClienteID),
    FOREIGN KEY (ProductoID) REFERENCES Productos (ProductoID)
);

-- Insertar datos de ejemplo en la tabla de ventas
INSERT INTO Ventas (VentaID, ClienteID, ProductoID, FechaVenta, Cantidad, TotalVenta)
VALUES
(1, 1, 101, '2022-01-05', 2, 51.98),
(2, 2, 102, '2022-01-10', 1, 39.99),
(3, 3, 103, '2022-01-15', 3, 149.97);