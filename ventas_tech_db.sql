-- ══════════════════════════════════════════════════════════════
-- TechStore — Ventas_Tech_DB
-- Autor: Micaela Vincenzetti
-- Fecha: 2026-12-05
-- Motor utilizado: SQL Server (SSMS)
-- ══════════════════════════════════════════════════════════════


-- === SECCIÓN 1: DROP ===
-- Se eliminan las tablas en orden inverso a las dependencias
-- (primero las que tienen FOREIGN KEY) para poder re-ejecutar el script.
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;


-- === SECCIÓN 2: CREATE ===
-- Orden: primero las tablas de dimensión sin dependencias,
-- después productos y, al final, la tabla de hechos (ventas).

-- Tabla categorias: las categorías viven en su propia tabla (3NF)
-- en lugar de repetirse como texto dentro de productos.
CREATE TABLE categorias (
    id_categoria      INT PRIMARY KEY,            -- INT: identificador entero y único
    nombre_categoria  VARCHAR(50) NOT NULL,       -- texto corto y obligatorio
    descripcion       VARCHAR(200)                -- opcional
);

-- Tabla clientes
CREATE TABLE clientes (
    id_cliente      INT PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    email           VARCHAR(100) UNIQUE,          -- UNIQUE: no puede haber dos clientes con el mismo email
    ciudad          VARCHAR(50),
    fecha_registro  DATE NOT NULL                 -- DATE y no VARCHAR: permite análisis temporal
);

-- Tabla productos
CREATE TABLE productos (
    id_producto      INT PRIMARY KEY,
    nombre_producto  VARCHAR(100) NOT NULL,
    id_categoria     INT,
    precio           DECIMAL(10, 2) NOT NULL,     -- DECIMAL y no FLOAT: evita errores de centavos
    stock            INT DEFAULT 0,               -- si no se informa, el stock inicial es 0
    activo           BIT DEFAULT 1,               -- BIT: solo dos estados (1 = a la venta, 0 = no)
    CONSTRAINT fk_productos_categorias
        FOREIGN KEY (id_categoria) REFERENCES categorias (id_categoria)
);

-- Tabla ventas (tabla de hechos)
CREATE TABLE ventas (
    id_venta         INT PRIMARY KEY,
    id_cliente       INT,
    id_producto      INT,
    cantidad         INT NOT NULL,
    precio_unitario  DECIMAL(10, 2) NOT NULL,     -- precio cobrado en la venta (histórico)
    fecha_venta      DATE NOT NULL,
    CONSTRAINT fk_ventas_clientes
        FOREIGN KEY (id_cliente) REFERENCES clientes (id_cliente),
    CONSTRAINT fk_ventas_productos
        FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
);


-- === SECCIÓN 3: INSERT ===
-- Se cargan primero las tablas sin dependencias y al final ventas.
-- Los nombres de columna van explícitos para no depender del orden.

-- categorias: 4 registros
INSERT INTO categorias (id_categoria, nombre_categoria, descripcion) VALUES
  (1, 'Computación',    'Laptops, PCs y monitores'),
  (2, 'Accesorios',     'Periféricos y complementos'),
  (3, 'Audio',          'Auriculares y parlantes'),
  (4, 'Almacenamiento', 'Discos y memorias');

-- clientes: 5 registros
INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
  (1, 'María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
  (2, 'Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
  (3, 'Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
  (4, 'Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
  (5, 'Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');

-- productos: 6 registros
INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES
  (1, 'Laptop Pro 15',      1, 1200.00, 15, 1),
  (2, 'Mouse Inalámbrico',  2,   28.00, 80, 1),
  (3, 'Monitor 4K 27',      1,  450.00, 12, 1),
  (4, 'Auriculares BT Pro', 3,  120.00, 35, 1),
  (5, 'SSD Externo 1TB',    4,  130.00, 18, 1),
  (6, 'Teclado Mecánico',   2,   95.00, 40, 1);

-- ventas: 10 registros
INSERT INTO ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES
  ( 1, 1, 1, 2, 1200.00, '2024-03-05'),
  ( 2, 2, 2, 5,   28.00, '2024-03-06'),
  ( 3, 3, 3, 1,  450.00, '2024-03-07'),
  ( 4, 1, 4, 2,  120.00, '2024-03-08'),
  ( 5, 4, 5, 3,  130.00, '2024-03-10'),
  ( 6, 2, 6, 4,   95.00, '2024-03-11'),
  ( 7, 5, 1, 1, 1200.00, '2024-03-12'),
  ( 8, 3, 2, 8,   28.00, '2024-03-13'),
  ( 9, 4, 4, 1,  120.00, '2024-03-14'),
  (10, 5, 3, 2,  450.00, '2024-03-15');


-- === SECCIÓN 4: VALIDACIÓN ===
SELECT * FROM categorias;   -- esperado: 4 filas
SELECT * FROM clientes;     -- esperado: 5 filas
SELECT * FROM productos;    -- esperado: 6 filas
SELECT * FROM ventas;       -- esperado: 10 filas
