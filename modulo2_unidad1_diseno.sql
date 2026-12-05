-- =====================================================================
-- modulo2_unidad1_diseno.sql
-- Diseño de tablas del sistema de gestión de ventas
-- Compatible con PostgreSQL y SQL Server (ver notas donde difieren)
-- =====================================================================


-- ---------------------------------------------------------------------
-- Tabla: clientes
-- Guarda quiénes compran en el negocio.
-- ---------------------------------------------------------------------
CREATE TABLE clientes (
    -- INT: el identificador es un número entero, sin decimales.
    -- PRIMARY KEY: cada cliente tiene un id único y obligatorio.
    id_cliente      INT PRIMARY KEY,

    -- VARCHAR(100): un nombre es texto de largo variable; 100 caracteres
    -- alcanzan para nombre y apellido y no desperdician espacio.
    nombre          VARCHAR(100),

    -- TEXT: para texto largo (biografía o notas) cuyo largo no se conoce.
    -- Nota SQL Server: TEXT está obsoleto allí; si usás SQL Server,
    -- reemplazalo por VARCHAR(MAX).
    perfil_bio      TEXT,

    -- DATE: solo interesa el día de registro, no la hora.
    fecha_registro  DATE
);


-- ---------------------------------------------------------------------
-- Tabla: productos
-- Guarda qué se vende.
-- ---------------------------------------------------------------------
CREATE TABLE productos (
    -- INT: identificador numérico entero.
    -- PRIMARY KEY: cada producto tiene un id único y obligatorio.
    id_producto     INT PRIMARY KEY,

    -- VARCHAR(255): una descripción es más larga que un nombre;
    -- 255 caracteres permiten una frase o dos.
    descripcion     VARCHAR(255),

    -- DECIMAL(10,2): hasta 10 dígitos en total, 2 de ellos decimales
    -- (por ejemplo 99999999.99). Se usa DECIMAL y no FLOAT porque FLOAT
    -- guarda aproximaciones y puede producir errores de centavos en dinero.
    precio          DECIMAL(10, 2),

    -- SMALLINT: el estado solo necesita dos valores (1 = a la venta,
    -- 0 = no disponible). Un número pequeño ocupa poco espacio y funciona
    -- igual en PostgreSQL y SQL Server (PostgreSQL no tiene TINYINT ni
    -- el tipo BIT de SQL Server).
    esta_activo     SMALLINT
);
