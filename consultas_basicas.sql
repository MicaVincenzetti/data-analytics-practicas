-- ══════════════════════════════════════════
-- TechStore — Consultas Básicas SELECT
-- Autor: Micaela Vincenzetti
-- Fecha: 2026-12-05
-- ══════════════════════════════════════════


-- Consulta 1: Exploración general de la tabla sales
-- SELECT * tiene sentido para explorar una tabla desconocida: permite ver
-- todas sus columnas y entender su estructura de un vistazo.
-- No conviene usarlo en reportes, aplicaciones ni código de producción:
-- trae columnas que nadie pidió, es más lento y el resultado cambia si
-- alguien agrega o reordena columnas en la tabla.
SELECT *
FROM sales;


-- Consulta 2: Selección de columnas específicas para finanzas
-- Solo se piden las tres columnas que el equipo necesita para identificar
-- al cliente, el producto y el monto (sin coma después de la última).
SELECT customer_id,
       product_id,
       total_amount
FROM sales;


-- Consulta 3: Selección con alias en español para stakeholders
-- AS renombra cada columna en el resultado, sin modificar la tabla.
-- Los alias usan snake_case (sin espacios) para evitar errores de sintaxis.
SELECT order_date   AS fecha_pedido,
       product_name AS nombre_producto,
       quantity     AS cantidad_unidades
FROM sales;
