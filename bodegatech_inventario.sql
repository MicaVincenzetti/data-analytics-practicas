-- ══════════════════════════════════════════
-- BodegaTech — Script de Inventario
-- Autor: [Tu nombre]
-- Fecha: [Fecha de entrega]
-- Motor: SQL Server (SSMS)
-- ══════════════════════════════════════════


-- ── SECCIÓN DDL ──────────────────────────

-- DROP TABLE: elimina la tabla si ya existe para poder re-ejecutar
-- el script completo sin errores.
DROP TABLE IF EXISTS inventario;

-- CREATE TABLE: define la estructura de la tabla inventario.
CREATE TABLE inventario (
    -- INT: el identificador es un número entero. PRIMARY KEY garantiza
    -- que cada producto tenga un id único y obligatorio.
    id_producto      INT PRIMARY KEY,

    -- VARCHAR(100): el nombre es texto de largo variable; 100 caracteres
    -- alcanzan para nombres como "Hub USB-C 7 puertos" sin desperdiciar espacio.
    nombre_producto  VARCHAR(100),

    -- VARCHAR(50): la categoría es una palabra corta (Audio, Accesorios...).
    categoria        VARCHAR(50),

    -- DECIMAL(10,2): precio en USD con hasta 10 dígitos y 2 decimales.
    -- Se usa DECIMAL y no FLOAT porque FLOAT guarda aproximaciones
    -- y puede generar errores de centavos en valores monetarios.
    precio_unitario  DECIMAL(10, 2),

    -- INT: las unidades en stock son siempre números enteros.
    stock_actual     INT,

    -- INT: el umbral de reposición también es una cantidad entera.
    stock_minimo     INT,

    -- DATE: solo importa el día de ingreso, no la hora.
    fecha_ingreso    DATE,

    -- TINYINT: el estado solo necesita dos valores (1 = disponible,
    -- 0 = descontinuado), así que un número muy pequeño ocupa poco espacio.
    -- En SQL Server se escribe TINYINT sin paréntesis (TINYINT(1) es de MySQL).
    activo           TINYINT
);


-- ── SECCIÓN DML ──────────────────────────

-- INSERT INTO: carga de los 10 productos iniciales.
-- Se especifican los nombres de las columnas para no depender del orden.
INSERT INTO inventario
    (id_producto, nombre_producto, categoria, precio_unitario,
     stock_actual, stock_minimo, fecha_ingreso, activo)
VALUES
    (1,  'Laptop Pro 15',        'Computación',    1200.00, 15,  3, '2024-01-10', 1),
    (2,  'Mouse Inalámbrico',    'Accesorios',       28.00, 80, 10, '2024-01-10', 1),
    (3,  'Monitor 4K 27"',       'Computación',     450.00, 12,  2, '2024-01-15', 1),
    (4,  'Teclado Mecánico',     'Accesorios',       95.00, 40,  5, '2024-01-15', 1),
    (5,  'Laptop Basic 14',      'Computación',     650.00, 20,  3, '2024-02-01', 1),
    (6,  'Auriculares BT Pro',   'Audio',           120.00, 35,  5, '2024-02-01', 1),
    (7,  'Hub USB-C 7 puertos',  'Accesorios',       45.00, 60, 10, '2024-02-10', 1),
    (8,  'Webcam HD 1080p',      'Accesorios',       85.00, 25,  5, '2024-02-10', 1),
    (9,  'SSD Externo 1TB',      'Almacenamiento',  130.00, 18,  3, '2024-03-01', 1),
    (10, 'Parlante Bluetooth',   'Audio',            60.00, 45,  8, '2024-03-01', 1);

-- UPDATE ventas del día: se resta del stock las unidades vendidas.
-- Cada UPDATE lleva WHERE id_producto = X para modificar solo ese producto.

-- Laptop Pro 15: 3 unidades vendidas (15 - 3 = 12)
UPDATE inventario
SET stock_actual = stock_actual - 3
WHERE id_producto = 1;

-- Mouse Inalámbrico: 12 unidades vendidas (80 - 12 = 68)
UPDATE inventario
SET stock_actual = stock_actual - 12
WHERE id_producto = 2;

-- Auriculares BT Pro: 5 unidades vendidas (35 - 5 = 30)
UPDATE inventario
SET stock_actual = stock_actual - 5
WHERE id_producto = 6;

-- UPDATE producto descontinuado: la Webcam HD 1080p ya no se vende.
UPDATE inventario
SET activo = 0
WHERE id_producto = 8;

-- SELECT validaciones: ver la tabla completa para confirmar la carga.
-- Esperado: Laptop Pro = 12, Mouse = 68, Auriculares = 30, Webcam activo = 0.
SELECT * FROM inventario;
