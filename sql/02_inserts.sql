--   SISTEMA DE GESTIÓN DE BIBLIOTECA
--   Archivo: 02_inserts.sql
--   Alumnos:
--     - Carlos Escandon Inga
--     - Victor Hugo Mercado Herquinio
--     - Valeria Rubi Lazaro Cortez



-- =========================================================
-- 1. CATEGORIA (10)
-- =========================================================
INSERT INTO CATEGORIA (id_categoria, nombre, descripcion) VALUES (1,  'Novela', 'Obras narrativas de ficción extensas');
INSERT INTO CATEGORIA (id_categoria, nombre, descripcion) VALUES (2,  'Ciencia Ficción', 'Narrativa especulativa y fantástica');
INSERT INTO CATEGORIA (id_categoria, nombre, descripcion) VALUES (3,  'Poesía', 'Obras en verso');
INSERT INTO CATEGORIA (id_categoria, nombre, descripcion) VALUES (4,  'Ensayo', 'Textos reflexivos y argumentativos');
INSERT INTO CATEGORIA (id_categoria, nombre, descripcion) VALUES (5,  'Historia', 'Obras de carácter histórico y tradiciones');
INSERT INTO CATEGORIA (id_categoria, nombre, descripcion) VALUES (6,  'Tecnología', 'Libros sobre tecnología y desarrollo de software');
INSERT INTO CATEGORIA (id_categoria, nombre, descripcion) VALUES (7,  'Programación', 'Manuales y guías de lenguajes de programación');
INSERT INTO CATEGORIA (id_categoria, nombre, descripcion) VALUES (8,  'Base de Datos', 'Libros sobre bases de datos y gestión de datos');
INSERT INTO CATEGORIA (id_categoria, nombre, descripcion) VALUES (9,  'Literatura Peruana', 'Obras de autores peruanos');
INSERT INTO CATEGORIA (id_categoria, nombre, descripcion) VALUES (10, 'Realismo Mágico', 'Narrativa latinoamericana con elementos mágicos');


-- =========================================================
-- 2. EDITORIAL (10)
-- =========================================================
INSERT INTO EDITORIAL (id_editorial, nombre, pais, sitio_web) VALUES (1,  'Alfaguara', 'España', 'www.alfaguara.com');
INSERT INTO EDITORIAL (id_editorial, nombre, pais, sitio_web) VALUES (2,  'Planeta', 'España', 'www.planetadelibros.com');
INSERT INTO EDITORIAL (id_editorial, nombre, pais, sitio_web) VALUES (3,  'Peisa', 'Perú', 'www.peisa.com.pe');
INSERT INTO EDITORIAL (id_editorial, nombre, pais, sitio_web) VALUES (4,  'Seix Barral', 'España', 'www.planetadelibros.com/editorial/seix-barral');
INSERT INTO EDITORIAL (id_editorial, nombre, pais, sitio_web) VALUES (5,  'Penguin Random House', 'España', 'www.penguinrandomhousegrupoeditorial.com');
INSERT INTO EDITORIAL (id_editorial, nombre, pais, sitio_web) VALUES (6,  'O''Reilly Media', 'Estados Unidos', 'www.oreilly.com');
INSERT INTO EDITORIAL (id_editorial, nombre, pais, sitio_web) VALUES (7,  'Pearson Education', 'Estados Unidos', 'www.pearson.com');
INSERT INTO EDITORIAL (id_editorial, nombre, pais, sitio_web) VALUES (8,  'Oracle Press (McGraw-Hill)', 'Estados Unidos', 'www.mhprofessional.com');
INSERT INTO EDITORIAL (id_editorial, nombre, pais, sitio_web) VALUES (9,  'Fondo de Cultura Económica', 'México', 'www.fondodeculturaeconomica.com');
INSERT INTO EDITORIAL (id_editorial, nombre, pais, sitio_web) VALUES (10, 'Santillana', 'España', 'www.santillana.com');


-- =========================================================
-- 3. AUTOR (15)
-- =========================================================
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (1,  'Mario', 'Vargas Llosa', 'Peruana');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (2,  'César', 'Vallejo', 'Peruana');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (3,  'José María', 'Arguedas', 'Peruana');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (4,  'Julio Ramón', 'Ribeyro', 'Peruana');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (5,  'Alfredo', 'Bryce Echenique', 'Peruana');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (6,  'Ricardo', 'Palma', 'Peruana');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (7,  'Gabriel', 'García Márquez', 'Colombiana');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (8,  'Jorge Luis', 'Borges', 'Argentina');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (9,  'Isabel', 'Allende', 'Chilena');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (10, 'Pablo', 'Neruda', 'Chilena');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (11, 'Miguel', 'de Cervantes Saavedra', 'Española');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (12, 'Robert C.', 'Martin', 'Estadounidense');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (13, 'Paul', 'Deitel', 'Estadounidense');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (14, 'Harvey', 'Deitel', 'Estadounidense');
INSERT INTO AUTOR (id_autor, nombres, apellidos, nacionalidad) VALUES (15, 'Sam R.', 'Alapati', 'Estadounidense');


-- =========================================================
-- 4. LIBRO (20)
-- =========================================================
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (1,  'La ciudad y los perros', 1, 'Español', 8,  TO_DATE('05/03/2022','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (2,  'Conversación en La Catedral', 1, 'Español', 5,  TO_DATE('12/06/2022','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (3,  'La casa verde', 4, 'Español', 4,  TO_DATE('20/01/2023','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (4,  'Los ríos profundos', 3, 'Español', 6,  TO_DATE('15/02/2022','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (5,  'La palabra del mudo', 3, 'Español', 5,  TO_DATE('10/05/2023','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (6,  'Un mundo para Julius', 3, 'Español', 4,  TO_DATE('22/07/2023','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (7,  'Tradiciones Peruanas', 3, 'Español', 7,  TO_DATE('18/03/2021','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (8,  'Cien años de soledad', 5, 'Español', 10, TO_DATE('01/01/2021','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (9,  'El amor en los tiempos del cólera', 5, 'Español', 6,  TO_DATE('14/09/2022','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (10, 'Ficciones', 2, 'Español', 5,  TO_DATE('09/11/2022','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (11, 'El Aleph', 2, 'Español', 4,  TO_DATE('09/11/2022','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (12, 'La casa de los espíritus', 5, 'Español', 5,  TO_DATE('03/04/2023','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (13, 'Veinte poemas de amor y una canción desesperada', 9, 'Español', 6,  TO_DATE('25/06/2021','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (14, 'Canto General', 9, 'Español', 3,  TO_DATE('25/06/2021','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (15, 'Don Quijote de la Mancha', 10, 'Español', 9,  TO_DATE('12/12/2020','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (16, 'Trilce', 3, 'Español', 4,  TO_DATE('30/08/2022','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (17, 'Clean Code', 7, 'Español', 12, TO_DATE('15/01/2023','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (18, 'Java: Cómo Programar', 7, 'Español', 10, TO_DATE('20/02/2023','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (19, 'Oracle Database 23c: The Complete Reference', 8, 'Inglés', 6,  TO_DATE('05/06/2024','DD/MM/YYYY'));
INSERT INTO LIBRO (id_libro, titulo, id_editorial, idioma, stock, fecha_registro) VALUES (20, 'Los jefes', 1, 'Español', 5,  TO_DATE('14/04/2022','DD/MM/YYYY'));


-- =========================================================
-- 5. LIBRO_CATEGORIA (30)
-- =========================================================
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (1, 1);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (1, 9);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (2, 1);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (3, 1);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (3, 9);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (4, 9);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (5, 9);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (6, 1);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (7, 9);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (7, 5);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (8, 1);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (8, 10);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (9, 1);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (9, 10);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (10, 2);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (11, 2);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (12, 1);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (12, 10);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (13, 3);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (14, 3);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (15, 1);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (16, 3);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (16, 9);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (17, 6);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (17, 7);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (18, 6);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (18, 7);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (19, 6);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (19, 8);
INSERT INTO LIBRO_CATEGORIA (id_libro, id_categoria) VALUES (20, 9);


-- =========================================================
-- 6. LIBRO_AUTOR (21)
-- =========================================================
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (1, 1);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (2, 1);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (3, 1);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (4, 3);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (5, 4);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (6, 5);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (7, 6);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (8, 7);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (9, 7);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (10, 8);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (11, 8);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (12, 9);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (13, 10);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (14, 10);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (15, 11);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (16, 2);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (17, 12);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (18, 13);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (18, 14);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (19, 15);
INSERT INTO LIBRO_AUTOR (id_libro, id_autor) VALUES (20, 1);


-- =========================================================
-- 7. USUARIO (15)
-- =========================================================
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (1,  'María Fernanda', 'Quispe Huamán',    '71234567', 'Av. Arequipa 1234, Lima',      '987654321', 'maria.quispe@gmail.com',      TO_DATE('10/01/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (2,  'Jorge Luis', 'Ramírez Torres',       '72345678', 'Jr. Cusco 456, Lima',          '987654322', 'jorge.ramirez@gmail.com',     TO_DATE('15/02/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (3,  'Ana Lucía', 'Flores Mamani',         '73456789', 'Av. Brasil 789, Lima',         '987654323', 'ana.flores@gmail.com',        TO_DATE('20/03/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (4,  'Carlos Alberto', 'Vargas Salazar',   '74567890', 'Av. La Marina 321, Lima',      '987654324', 'carlos.vargas@gmail.com',     TO_DATE('05/04/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (5,  'Rosa Elena', 'Condori Apaza',        '75678901', 'Jr. Puno 654, Lima',           '987654325', 'rosa.condori@gmail.com',      TO_DATE('18/05/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (6,  'Luis Fernando', 'Chávez Rojas',      '76789012', 'Av. Universitaria 987, Lima',  '987654326', 'luis.chavez@gmail.com',       TO_DATE('22/06/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (7,  'Diana Carolina', 'Paredes Ríos',     '77890123', 'Jr. Ica 147, Lima',            '987654327', 'diana.paredes@gmail.com',     TO_DATE('30/07/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (8,  'Miguel Ángel', 'Huamán Vega',        '78901234', 'Av. Tacna 258, Lima',          '987654328', 'miguel.huaman@gmail.com',     TO_DATE('12/08/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (9,  'Patricia Isabel', 'Cárdenas Soto',   '79012345', 'Jr. Junín 369, Lima',          '987654329', 'patricia.cardenas@gmail.com', TO_DATE('25/09/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (10, 'José Antonio', 'Mendoza Cruz',       '70123456', 'Av. Colonial 741, Lima',       '987654330', 'jose.mendoza@gmail.com',      TO_DATE('03/10/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (11, 'Karina Milagros', 'Torres Delgado',  '71235678', 'Jr. Lampa 852, Lima',          '987654331', 'karina.torres@gmail.com',     TO_DATE('14/11/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (12, 'Sandra Beatriz', 'Rivera Campos',    '72346789', 'Av. Grau 963, Lima',           '987654332', 'sandra.rivera@gmail.com',     TO_DATE('28/12/2024','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (13, 'Renzo Alexander', 'Guevara Núñez',   '73457890', 'Jr. Ayacucho 159, Lima',       '987654333', 'renzo.guevara@gmail.com',     TO_DATE('09/01/2025','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (14, 'Fiorella Antonella', 'Sánchez Paz',  '74568901', 'Av. Angamos 267, Lima',        '987654334', 'fiorella.sanchez@gmail.com',  TO_DATE('19/02/2025','DD/MM/YYYY'), 'INACTIVO');
INSERT INTO USUARIO (id_usuario, nombres, apellidos, dni, direccion, telefono, correo, fecha_registro, estado) VALUES
 (15, 'Gianmarco Rafael', 'Espinoza León',  '75679012', 'Jr. Huancavelica 378, Lima',   '987654335', 'gianmarco.espinoza@gmail.com',TO_DATE('27/03/2025','DD/MM/YYYY'), 'INACTIVO');


-- =========================================================
-- 8. BIBLIOTECARIO (10)
-- =========================================================
INSERT INTO BIBLIOTECARIO (id_bibliotecario, nombres, apellidos, dni, correo, telefono, turno, fecha_contratacion, estado) VALUES
 (1,  'Elena Beatriz', 'Morales Quiroz',    '80123456', 'elena.morales@biblioteca.pe',    '965123401', 'M', TO_DATE('10/01/2020','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO BIBLIOTECARIO (id_bibliotecario, nombres, apellidos, dni, correo, telefono, turno, fecha_contratacion, estado) VALUES
 (2,  'Roberto Carlos', 'Salinas Vega',     '80234567', 'roberto.salinas@biblioteca.pe',  '965123402', 'T', TO_DATE('15/03/2020','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO BIBLIOTECARIO (id_bibliotecario, nombres, apellidos, dni, correo, telefono, turno, fecha_contratacion, estado) VALUES
 (3,  'Yolanda Marisol', 'Ponce Díaz',      '80345678', 'yolanda.ponce@biblioteca.pe',    '965123403', 'N', TO_DATE('20/06/2020','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO BIBLIOTECARIO (id_bibliotecario, nombres, apellidos, dni, correo, telefono, turno, fecha_contratacion, estado) VALUES
 (4,  'Fernando Javier', 'Aguirre Cabrera', '80456789', 'fernando.aguirre@biblioteca.pe', '965123404', 'M', TO_DATE('05/09/2021','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO BIBLIOTECARIO (id_bibliotecario, nombres, apellidos, dni, correo, telefono, turno, fecha_contratacion, estado) VALUES
 (5,  'Cecilia Rocío', 'Bautista Herrera',  '80567890', 'cecilia.bautista@biblioteca.pe', '965123405', 'T', TO_DATE('18/11/2021','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO BIBLIOTECARIO (id_bibliotecario, nombres, apellidos, dni, correo, telefono, turno, fecha_contratacion, estado) VALUES
 (6,  'Alberto Manuel', 'Zegarra Ortiz',    '80678901', 'alberto.zegarra@biblioteca.pe',  '965123406', 'N', TO_DATE('22/02/2022','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO BIBLIOTECARIO (id_bibliotecario, nombres, apellidos, dni, correo, telefono, turno, fecha_contratacion, estado) VALUES
 (7,  'Milagros Pilar', 'Contreras Reyes',  '80789012', 'milagros.contreras@biblioteca.pe','965123407', 'M', TO_DATE('30/05/2022','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO BIBLIOTECARIO (id_bibliotecario, nombres, apellidos, dni, correo, telefono, turno, fecha_contratacion, estado) VALUES
 (8,  'Edwin Rolando', 'Ccama Mamani',      '80890123', 'edwin.ccama@biblioteca.pe',      '965123408', 'T', TO_DATE('14/08/2022','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO BIBLIOTECARIO (id_bibliotecario, nombres, apellidos, dni, correo, telefono, turno, fecha_contratacion, estado) VALUES
 (9,  'Vanessa Lucía', 'Neyra Castillo',    '80901234', 'vanessa.neyra@biblioteca.pe',    '965123409', 'N', TO_DATE('09/12/2022','DD/MM/YYYY'), 'ACTIVO');
INSERT INTO BIBLIOTECARIO (id_bibliotecario, nombres, apellidos, dni, correo, telefono, turno, fecha_contratacion, estado) VALUES
 (10, 'Hugo Daniel', 'Escobar Tello',       '81012345', 'hugo.escobar@biblioteca.pe',     '965123410', 'M', TO_DATE('25/03/2023','DD/MM/YYYY'), 'INACTIVO');


-- =========================================================
-- 9. PRESTAMO (50)
--    Concentración deliberada en: Clean Code (17), Cien años de
--    soledad (8), La ciudad y los perros (1), Java: Cómo Programar (18)
--    y Don Quijote de la Mancha (15) -> libros más prestados.
-- =========================================================
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (1,  1,  1,  1,  TO_DATE('10/02/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (2,  5,  1,  3,  TO_DATE('05/03/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (3,  2,  1,  2,  TO_DATE('20/05/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (4,  9,  1,  5,  TO_DATE('01/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (5,  11, 1,  7,  TO_DATE('10/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (6,  14, 1,  9,  TO_DATE('25/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (7,  3,  2,  4,  TO_DATE('15/02/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (8,  7,  2,  6,  TO_DATE('05/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (9,  4,  3,  8,  TO_DATE('12/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (10, 6,  4,  10, TO_DATE('01/03/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (11, 8,  5,  1,  TO_DATE('18/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (12, 10, 6,  2,  TO_DATE('20/02/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (13, 12, 7,  3,  TO_DATE('08/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (14, 1,  8,  4,  TO_DATE('05/02/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (15, 13, 8,  5,  TO_DATE('15/03/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (16, 2,  8,  6,  TO_DATE('10/05/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (17, 6,  8,  7,  TO_DATE('25/05/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (18, 9,  8,  8,  TO_DATE('02/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (19, 15, 8,  9,  TO_DATE('15/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (20, 4,  8,  10, TO_DATE('28/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (21, 5,  9,  1,  TO_DATE('25/02/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (22, 14, 9,  2,  TO_DATE('20/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (23, 7,  10, 3,  TO_DATE('10/03/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (24, 3,  10, 4,  TO_DATE('04/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (25, 11, 11, 5,  TO_DATE('16/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (26, 8,  12, 6,  TO_DATE('20/03/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (27, 12, 13, 7,  TO_DATE('09/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (28, 10, 14, 8,  TO_DATE('28/02/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (29, 1,  15, 9,  TO_DATE('02/03/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (30, 6,  15, 10, TO_DATE('10/04/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (31, 9,  15, 1,  TO_DATE('06/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (32, 13, 15, 2,  TO_DATE('22/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (33, 2,  16, 3,  TO_DATE('14/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (34, 4,  17, 4,  TO_DATE('08/02/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (35, 15, 17, 5,  TO_DATE('18/03/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (36, 5,  17, 6,  TO_DATE('22/04/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (37, 7,  17, 7,  TO_DATE('12/05/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (38, 10, 17, 8,  TO_DATE('28/05/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (39, 3,  17, 9,  TO_DATE('03/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (40, 14, 17, 10, TO_DATE('17/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (41, 8,  17, 1,  TO_DATE('27/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (42, 11, 18, 2,  TO_DATE('18/02/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (43, 6,  18, 3,  TO_DATE('25/03/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (44, 12, 18, 4,  TO_DATE('15/05/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (45, 9,  18, 5,  TO_DATE('07/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (46, 1,  18, 6,  TO_DATE('24/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (47, 13, 19, 7,  TO_DATE('08/03/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (48, 15, 19, 8,  TO_DATE('11/06/2026','DD/MM/YYYY'), 'PRESTADO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (49, 2,  20, 9,  TO_DATE('22/02/2026','DD/MM/YYYY'), 'DEVUELTO');
INSERT INTO PRESTAMO (id_prestamo, id_usuario, id_libro, id_bibliotecario, fecha_prestamo, estado) VALUES (50, 4,  20, 10, TO_DATE('19/06/2026','DD/MM/YYYY'), 'PRESTADO');


-- =========================================================
-- 10. DEVOLUCION (20) - una por cada préstamo con estado DEVUELTO
--     Regla de negocio: la fecha de devolución esperada es
--     fecha_prestamo + 7 días. 10 devoluciones dentro de plazo,
--     10 devoluciones tardías (algunas además con daño al libro).
-- =========================================================
-- Prestamo 1  (10/02) -> esperado 17/02 -> devuelto 16/02: A TIEMPO
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (1,  1,  1,  TO_DATE('16/02/2026','DD/MM/YYYY'), 'Devuelto dentro del plazo de 7 días. Libro en buen estado.');
-- Prestamo 2  (05/03) -> esperado 12/03 -> devuelto 12/03: A TIEMPO (límite)
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (2,  2,  3,  TO_DATE('12/03/2026','DD/MM/YYYY'), 'Devuelto justo en la fecha límite. Buen estado.');
-- Prestamo 7  (15/02) -> esperado 22/02 -> devuelto 27/02: TARDE (5 días)
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (3,  7,  4,  TO_DATE('27/02/2026','DD/MM/YYYY'), 'Devolución con 5 días de retraso respecto al plazo de 7 días. Libro en buen estado.');
-- Prestamo 10 (01/03) -> esperado 08/03 -> devuelto 07/03: A TIEMPO
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (4,  10, 10, TO_DATE('07/03/2026','DD/MM/YYYY'), 'Devuelto dentro del plazo. Buen estado.');
-- Prestamo 12 (20/02) -> esperado 27/02 -> devuelto 07/03: TARDE (8 días)
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (5,  12, 2,  TO_DATE('07/03/2026','DD/MM/YYYY'), 'Devolución con 8 días de retraso. Usuario indicó olvido de la fecha límite.');
-- Prestamo 14 (05/02) -> esperado 12/02 -> devuelto 25/02: TARDE (13 días) + daño
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (6,  14, 4,  TO_DATE('25/02/2026','DD/MM/YYYY'), 'Devolución con 13 días de retraso. Además se observó una página doblada en el ejemplar.');
-- Prestamo 15 (15/03) -> esperado 22/03 -> devuelto 22/03: A TIEMPO (límite)
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (7,  15, 5,  TO_DATE('22/03/2026','DD/MM/YYYY'), 'Devuelto en la fecha límite. Buen estado.');
-- Prestamo 21 (25/02) -> esperado 04/03 -> devuelto 15/03: TARDE (11 días)
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (8,  21, 1,  TO_DATE('15/03/2026','DD/MM/YYYY'), 'Devolución con 11 días de retraso. Libro en buen estado.');
-- Prestamo 23 (10/03) -> esperado 17/03 -> devuelto 20/03: TARDE (3 días)
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (9,  23, 3,  TO_DATE('20/03/2026','DD/MM/YYYY'), 'Devolución con 3 días de retraso. Buen estado.');
-- Prestamo 26 (20/03) -> esperado 27/03 -> devuelto 25/03: A TIEMPO
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (10, 26, 6,  TO_DATE('25/03/2026','DD/MM/YYYY'), 'Devuelto dentro del plazo. Buen estado.');
-- Prestamo 28 (28/02) -> esperado 07/03 -> devuelto 07/03: A TIEMPO (límite)
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (11, 28, 8,  TO_DATE('07/03/2026','DD/MM/YYYY'), 'Devuelto en la fecha límite. Buen estado.');
-- Prestamo 29 (02/03) -> esperado 09/03 -> devuelto 08/03: A TIEMPO
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (12, 29, 9,  TO_DATE('08/03/2026','DD/MM/YYYY'), 'Devuelto dentro del plazo. Buen estado.');
-- Prestamo 30 (10/04) -> esperado 17/04 -> devuelto 05/05: TARDE (18 días)
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (13, 30, 10, TO_DATE('05/05/2026','DD/MM/YYYY'), 'Devolución con 18 días de retraso. Se contactó al usuario en dos ocasiones.');
-- Prestamo 34 (08/02) -> esperado 15/02 -> devuelto 15/02: A TIEMPO (límite) + daño
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (14, 34, 4,  TO_DATE('15/02/2026','DD/MM/YYYY'), 'Devuelto en la fecha límite, sin embargo se observó el lomo despegado del ejemplar.');
-- Prestamo 35 (18/03) -> esperado 25/03 -> devuelto 01/04: TARDE (7 días)
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (15, 35, 5,  TO_DATE('01/04/2026','DD/MM/YYYY'), 'Devolución con 7 días de retraso. Buen estado.');
-- Prestamo 36 (22/04) -> esperado 29/04 -> devuelto 01/05: TARDE (2 días) + daño
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (16, 36, 6,  TO_DATE('01/05/2026','DD/MM/YYYY'), 'Devolución con 2 días de retraso. Además presenta una mancha de café en la portada.');
-- Prestamo 42 (18/02) -> esperado 25/02 -> devuelto 23/02: A TIEMPO
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (17, 42, 2,  TO_DATE('23/02/2026','DD/MM/YYYY'), 'Devuelto dentro del plazo. Buen estado.');
-- Prestamo 43 (25/03) -> esperado 01/04 -> devuelto 14/04: TARDE (13 días)
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (18, 43, 3,  TO_DATE('14/04/2026','DD/MM/YYYY'), 'Devolución con 13 días de retraso. Buen estado.');
-- Prestamo 47 (08/03) -> esperado 15/03 -> devuelto 14/03: A TIEMPO
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (19, 47, 7,  TO_DATE('14/03/2026','DD/MM/YYYY'), 'Devuelto dentro del plazo. Buen estado.');
-- Prestamo 49 (22/02) -> esperado 01/03 -> devuelto 04/03: TARDE (3 días) + daño
INSERT INTO DEVOLUCION (id_devolucion, id_prestamo, id_bibliotecario, fecha_devolucion, observaciones) VALUES (20, 49, 9,  TO_DATE('04/03/2026','DD/MM/YYYY'), 'Devolución con 3 días de retraso. Se observó la esquina de la portada doblada.');


-- =========================================================
-- 11. MULTA (10)
--     Motivos mixtos: retraso (>7 días desde fecha_prestamo),
--     daño al libro, o ambos. condicion_libro = observación corta
--     del bibliotecario; el detalle extendido va en DEVOLUCION.observaciones.
--     Montos entre S/5.00 y S/50.00.
-- =========================================================
INSERT INTO MULTA (id_multa, id_prestamo, condicion_libro, monto, fecha_pago, estado) VALUES (1,  7,  'Buen estado',            10.00, TO_DATE('01/03/2026','DD/MM/YYYY'), 'PAGADA');    -- 5 días de retraso
INSERT INTO MULTA (id_multa, id_prestamo, condicion_libro, monto, fecha_pago, estado) VALUES (2,  12, 'Buen estado',            16.00, TO_DATE('10/03/2026','DD/MM/YYYY'), 'PAGADA');    -- 8 días de retraso
INSERT INTO MULTA (id_multa, id_prestamo, condicion_libro, monto, fecha_pago, estado) VALUES (3,  14, 'Página doblada',         35.00, NULL,                                'PENDIENTE'); -- 13 días de retraso + daño
INSERT INTO MULTA (id_multa, id_prestamo, condicion_libro, monto, fecha_pago, estado) VALUES (4,  21, 'Buen estado',            22.00, TO_DATE('18/03/2026','DD/MM/YYYY'), 'PAGADA');    -- 11 días de retraso
INSERT INTO MULTA (id_multa, id_prestamo, condicion_libro, monto, fecha_pago, estado) VALUES (5,  30, 'Buen estado',            40.00, TO_DATE('08/05/2026','DD/MM/YYYY'), 'PAGADA');    -- 18 días de retraso
INSERT INTO MULTA (id_multa, id_prestamo, condicion_libro, monto, fecha_pago, estado) VALUES (6,  34, 'Lomo despegado',         12.00, TO_DATE('18/02/2026','DD/MM/YYYY'), 'PAGADA');    -- sin retraso, solo daño
INSERT INTO MULTA (id_multa, id_prestamo, condicion_libro, monto, fecha_pago, estado) VALUES (7,  35, 'Buen estado',            15.00, NULL,                                'PENDIENTE'); -- 7 días de retraso
INSERT INTO MULTA (id_multa, id_prestamo, condicion_libro, monto, fecha_pago, estado) VALUES (8,  36, 'Mancha de café',         20.00, NULL,                                'PENDIENTE'); -- 2 días de retraso + daño
INSERT INTO MULTA (id_multa, id_prestamo, condicion_libro, monto, fecha_pago, estado) VALUES (9,  43, 'Buen estado',            28.00, TO_DATE('17/04/2026','DD/MM/YYYY'), 'PAGADA');    -- 13 días de retraso
INSERT INTO MULTA (id_multa, id_prestamo, condicion_libro, monto, fecha_pago, estado) VALUES (10, 49, 'Esquina doblada',        15.00, NULL,                                'PENDIENTE'); -- 3 días de retraso + daño


COMMIT;


-- =========================================================
-- 12. Sincronizar secuencias con los IDs insertados manualmente
--     (los triggers no dispararon NEXTVAL porque los IDs se
--     insertaron explícitamente; esto deja las secuencias listas
--     para que la aplicación siga insertando sin colisiones)
-- =========================================================
DECLARE
    v_max NUMBER;
    v_cur NUMBER;
    PROCEDURE sync_seq(p_seq VARCHAR2, p_max NUMBER) IS
        v_val NUMBER;
    BEGIN
        EXECUTE IMMEDIATE 'SELECT ' || p_seq || '.NEXTVAL FROM dual' INTO v_val;
        WHILE v_val < p_max LOOP
            EXECUTE IMMEDIATE 'SELECT ' || p_seq || '.NEXTVAL FROM dual' INTO v_val;
        END LOOP;
    END;
BEGIN
    SELECT MAX(id_categoria)     INTO v_max FROM CATEGORIA;     sync_seq('SEQ_CATEGORIA', v_max);
    SELECT MAX(id_editorial)     INTO v_max FROM EDITORIAL;     sync_seq('SEQ_EDITORIAL', v_max);
    SELECT MAX(id_libro)         INTO v_max FROM LIBRO;         sync_seq('SEQ_LIBRO', v_max);
    SELECT MAX(id_autor)         INTO v_max FROM AUTOR;         sync_seq('SEQ_AUTOR', v_max);
    SELECT MAX(id_usuario)       INTO v_max FROM USUARIO;       sync_seq('SEQ_USUARIO', v_max);
    SELECT MAX(id_bibliotecario) INTO v_max FROM BIBLIOTECARIO; sync_seq('SEQ_BIBLIOTECARIO', v_max);
    SELECT MAX(id_prestamo)      INTO v_max FROM PRESTAMO;      sync_seq('SEQ_PRESTAMO', v_max);
    SELECT MAX(id_devolucion)    INTO v_max FROM DEVOLUCION;    sync_seq('SEQ_DEVOLUCION', v_max);
    SELECT MAX(id_multa)         INTO v_max FROM MULTA;         sync_seq('SEQ_MULTA', v_max);
END;
/