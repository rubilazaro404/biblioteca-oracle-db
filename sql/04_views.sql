--   SISTEMA DE GESTIÓN DE BIBLIOTECA
--   Archivo: 04_views.sql
--   Alumnos:
--     - Carlos Escandon Inga
--     - Victor Hugo Mercado Herquinio
--     - Valeria Rubi Lazaro Cortez


-- Diseño de interfaces ________________________________________________________________________________________________________________

-- 1. Gestión de Libros
CREATE OR REPLACE VIEW VW_GESTION_LIBROS AS
SELECT
    l.id_libro,
    l.titulo,
    e.nombre AS editorial,
    l.idioma,
    l.stock,
    l.fecha_registro
FROM LIBRO l
LEFT JOIN EDITORIAL e
    ON l.id_editorial = e.id_editorial;

--
SELECT * FROM VW_GESTION_LIBROS;


-- 2. Gestión de Usuarios
CREATE OR REPLACE VIEW VW_GESTION_USUARIOS AS
SELECT
    id_usuario,
    nombres,
    apellidos,
    dni,
    telefono,
    correo,
    estado,
    fecha_registro
FROM USUARIO;

SELECT * FROM VW_GESTION_USUARIOS;


-- 3. Gestión de Préstamos
CREATE OR REPLACE VIEW VW_GESTION_PRESTAMOS AS
SELECT
    p.id_prestamo,

    u.nombres || ' ' || u.apellidos AS usuario,

    l.titulo,

    b.nombres || ' ' || b.apellidos AS bibliotecario,

    p.fecha_prestamo,

    p.estado

FROM PRESTAMO p

JOIN USUARIO u
ON p.id_usuario = u.id_usuario

JOIN LIBRO l
ON p.id_libro = l.id_libro

JOIN BIBLIOTECARIO b
ON p.id_bibliotecario = b.id_bibliotecario;



SELECT * FROM VW_GESTION_PRESTAMOS;




-- 4. Gestión de Devoluciones

CREATE OR REPLACE VIEW VW_GESTION_DEVOLUCIONES AS
SELECT

    d.id_devolucion,

    p.id_prestamo,

    u.nombres || ' ' || u.apellidos AS usuario,

    l.titulo,

    d.fecha_devolucion,

    b.nombres || ' ' || b.apellidos AS bibliotecario,

    d.observaciones

FROM DEVOLUCION d

JOIN PRESTAMO p
ON d.id_prestamo = p.id_prestamo

JOIN USUARIO u
ON p.id_usuario = u.id_usuario

JOIN LIBRO l
ON p.id_libro = l.id_libro

JOIN BIBLIOTECARIO b
ON d.id_bibliotecario = b.id_bibliotecario;


SELECT * FROM VW_GESTION_DEVOLUCIONES;

-- 5. Gestión de Multas
CREATE OR REPLACE VIEW VW_GESTION_MULTAS AS
SELECT

    m.id_multa,

    u.nombres || ' ' || u.apellidos AS usuario,

    l.titulo,

    m.condicion_libro,

    m.monto,

    m.fecha_pago,

    m.estado

FROM MULTA m

JOIN PRESTAMO p
ON m.id_prestamo = p.id_prestamo

JOIN USUARIO u
ON p.id_usuario = u.id_usuario

JOIN LIBRO l
ON p.id_libro = l.id_libro;


SELECT * FROM VW_GESTION_MULTAS;



