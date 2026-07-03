--   SISTEMA DE GESTIÓN DE BIBLIOTECA
--   Archivo: 03_queries .sql
--   Alumnos:
--     - Carlos Escandon Inga
--     - Victor Hugo Mercado Herquinio
--     - Valeria Rubi Lazaro Cortez



-- Consultas de la Idea de Negocio_______________________________________________________________________________________


-- Consulta 1: Usuarios con préstamos activos. 
SELECT
    p.id_prestamo,  
    u.id_usuario,
    u.nombres || ' ' || u.apellidos AS usuario,
    l.titulo,
    p.fecha_prestamo
FROM PRESTAMO p
INNER JOIN USUARIO u
    ON p.id_usuario = u.id_usuario
INNER JOIN LIBRO l
    ON p.id_libro = l.id_libro
WHERE p.estado = 'PRESTADO'
ORDER BY usuario;


-- Consulta 2: Libros más prestados. 
SELECT
    l.id_libro,
    l.titulo,
    COUNT(*) AS cantidad_prestamos
FROM PRESTAMO p
INNER JOIN LIBRO l
    ON p.id_libro = l.id_libro
GROUP BY
    l.id_libro,
    l.titulo
ORDER BY cantidad_prestamos DESC;


-- Consulta 3: Multas pendientes. 
SELECT
    m.id_multa,
    u.nombres || ' ' || u.apellidos AS usuario,
    l.titulo,
    m.monto,
    m.estado
FROM MULTA m
INNER JOIN PRESTAMO p
    ON m.id_prestamo = p.id_prestamo
INNER JOIN USUARIO u
    ON p.id_usuario = u.id_usuario
INNER JOIN LIBRO l
    ON p.id_libro = l.id_libro
WHERE m.estado = 'PENDIENTE'
ORDER BY m.monto DESC;


-- Consulta 4: Disponibilidad de libros por categoría
SELECT
    c.nombre AS categoria,
    l.titulo,
    l.stock
FROM LIBRO l
INNER JOIN LIBRO_CATEGORIA lc
    ON l.id_libro = lc.id_libro
INNER JOIN CATEGORIA c
    ON lc.id_categoria = c.id_categoria
WHERE l.stock > 0
ORDER BY
    c.nombre,
    l.titulo;


-- Consulta 5: Historial de préstamos por usuario. 
SELECT
    u.nombres || ' ' || u.apellidos AS usuario,
    l.titulo,
    p.fecha_prestamo,
    p.estado
FROM PRESTAMO p
INNER JOIN USUARIO u
    ON p.id_usuario = u.id_usuario
INNER JOIN LIBRO l
    ON p.id_libro = l.id_libro
ORDER BY
    usuario,
    p.fecha_prestamo DESC;


-- Consulta 6:  Turno con mayor cantidad de préstamos. 

SELECT *
FROM (
    SELECT
        CASE b.turno
            WHEN 'M' THEN 'Mañana'
            WHEN 'T' THEN 'Tarde'
            WHEN 'N' THEN 'Noche'
        END AS turno,
        COUNT(*) AS cantidad_prestamos
    FROM PRESTAMO p
    INNER JOIN BIBLIOTECARIO b
        ON p.id_bibliotecario = b.id_bibliotecario
    GROUP BY b.turno
    ORDER BY cantidad_prestamos DESC
)
WHERE ROWNUM = 1;































-----------------------

CREATE OR REPLACE VIEW VW_PRESTAMOS_VENCIDOS AS
SELECT
    p.id_prestamo,
    u.nombres || ' ' || u.apellidos AS usuario,
    l.titulo,
    p.fecha_prestamo,
    p.fecha_prestamo + 7 AS fecha_vencimiento,
    TRUNC(SYSDATE) - (p.fecha_prestamo + 7) AS dias_atraso
FROM PRESTAMO p
JOIN USUARIO u ON p.id_usuario = u.id_usuario
JOIN LIBRO l ON p.id_libro = l.id_libro
WHERE p.estado = 'PRESTADO'
  AND TRUNC(SYSDATE) > p.fecha_prestamo + 7;



SELECT * FROM VW_PRESTAMOS_VENCIDOS;


SELECT * FROM DEVOLUCION;
SELECT * FROM MULTA;

