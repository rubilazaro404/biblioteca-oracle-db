
--   SISTEMA DE GESTIÓN DE BIBLIOTECA
--   Archivo: 01_tables.sql 

-- Alumnos:
-- - Carlos Escandon Inga
-- - Victor Hugo Mercado Herquinio
-- - Valeria Rubi Lazaro Cortez


-- SECUENCIAS


CREATE SEQUENCE SEQ_CATEGORIA       START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE SEQ_EDITORIAL       START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE SEQ_LIBRO           START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE SEQ_AUTOR           START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE SEQ_USUARIO         START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE SEQ_BIBLIOTECARIO   START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE SEQ_PRESTAMO        START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE SEQ_DEVOLUCION      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE SEQ_MULTA           START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;



-- 1. CATEGORIA

CREATE TABLE CATEGORIA (
    id_categoria    NUMBER          PRIMARY KEY,
    nombre          VARCHAR2(100)   NOT NULL,
    descripcion     VARCHAR2(255),
    CONSTRAINT uq_categoria_nombre UNIQUE (nombre)
);

CREATE OR REPLACE TRIGGER TRG_PK_CATEGORIA
BEFORE INSERT ON CATEGORIA
FOR EACH ROW
BEGIN
    IF :NEW.id_categoria IS NULL THEN
        :NEW.id_categoria := SEQ_CATEGORIA.NEXTVAL;
    END IF;
END;
/


-- 2. EDITORIAL

CREATE TABLE EDITORIAL (
    id_editorial    NUMBER          PRIMARY KEY,
    nombre          VARCHAR2(150)   NOT NULL,
    pais            VARCHAR2(80),
    sitio_web       VARCHAR2(200),
    CONSTRAINT uq_editorial_nombre UNIQUE (nombre)
);

CREATE OR REPLACE TRIGGER TRG_PK_EDITORIAL
BEFORE INSERT ON EDITORIAL
FOR EACH ROW
BEGIN
    IF :NEW.id_editorial IS NULL THEN
        :NEW.id_editorial := SEQ_EDITORIAL.NEXTVAL;
    END IF;
END;
/


-- 3. LIBRO


CREATE TABLE LIBRO (
    id_libro        NUMBER          PRIMARY KEY,
    titulo          VARCHAR2(200)   NOT NULL,
    id_editorial    NUMBER,
    idioma          VARCHAR2(50),                       
    stock           NUMBER(4)       DEFAULT 0,
    fecha_registro  DATE            DEFAULT SYSDATE,

    CONSTRAINT chk_stock
        CHECK (stock >= 0),                            
    CONSTRAINT fk_libro_editorial
        FOREIGN KEY (id_editorial)
        REFERENCES EDITORIAL(id_editorial)
        ON DELETE SET NULL
);

CREATE OR REPLACE TRIGGER TRG_PK_LIBRO
BEFORE INSERT ON LIBRO
FOR EACH ROW
BEGIN
    IF :NEW.id_libro IS NULL THEN
        :NEW.id_libro := SEQ_LIBRO.NEXTVAL;
    END IF;
END;
/


-- 4. LIBRO_CATEGORIA 

CREATE TABLE LIBRO_CATEGORIA (
    id_libro        NUMBER      NOT NULL,
    id_categoria    NUMBER      NOT NULL,
   
    CONSTRAINT pk_libro_categoria
        PRIMARY KEY (id_libro, id_categoria),
    CONSTRAINT fk_lc_libro
        FOREIGN KEY (id_libro)
        REFERENCES LIBRO(id_libro)
        ON DELETE CASCADE,
    CONSTRAINT fk_lc_categoria
        FOREIGN KEY (id_categoria)
        REFERENCES CATEGORIA(id_categoria)
        ON DELETE CASCADE
);



-- 5. AUTOR

CREATE TABLE AUTOR (
    id_autor        NUMBER          PRIMARY KEY,
    nombres         VARCHAR2(100)   NOT NULL,
    apellidos       VARCHAR2(100)   NOT NULL,
    nacionalidad    VARCHAR2(80),
    CONSTRAINT uq_autor UNIQUE (nombres, apellidos)
);

CREATE OR REPLACE TRIGGER TRG_PK_AUTOR
BEFORE INSERT ON AUTOR
FOR EACH ROW
BEGIN
    IF :NEW.id_autor IS NULL THEN
        :NEW.id_autor := SEQ_AUTOR.NEXTVAL;
    END IF;
END;
/



-- 6. LIBRO_AUTOR

CREATE TABLE LIBRO_AUTOR (
    id_libro    NUMBER  NOT NULL,
    id_autor    NUMBER  NOT NULL,

    CONSTRAINT pk_libro_autor
        PRIMARY KEY (id_libro, id_autor),
    CONSTRAINT fk_la_libro
        FOREIGN KEY (id_libro)
        REFERENCES LIBRO(id_libro)
        ON DELETE CASCADE,
    CONSTRAINT fk_la_autor
        FOREIGN KEY (id_autor)
        REFERENCES AUTOR(id_autor)
        ON DELETE CASCADE
);



-- 7. USUARIO


CREATE TABLE USUARIO (
    id_usuario      NUMBER          PRIMARY KEY,
    nombres         VARCHAR2(100)   NOT NULL,
    apellidos       VARCHAR2(100)   NOT NULL,
    dni             CHAR(8),
    direccion       VARCHAR2(200),
    telefono        VARCHAR2(15),
    correo          VARCHAR2(150)   NOT NULL,
    fecha_registro  DATE            DEFAULT SYSDATE,
    estado          VARCHAR2(10)    DEFAULT 'ACTIVO',

    CONSTRAINT uq_usuario_dni       UNIQUE (dni),
    CONSTRAINT uq_usuario_correo    UNIQUE (correo),
    CONSTRAINT chk_estado_usuario   CHECK (estado   IN ('ACTIVO','INACTIVO')),
    CONSTRAINT chk_dni_usuario      CHECK (REGEXP_LIKE(dni, '^[0-9]{8}$'))
);

CREATE OR REPLACE TRIGGER TRG_PK_USUARIO
BEFORE INSERT ON USUARIO
FOR EACH ROW
BEGIN
    IF :NEW.id_usuario IS NULL THEN
        :NEW.id_usuario := SEQ_USUARIO.NEXTVAL;
    END IF;
END;
/



-- 8. BIBLIOTECARIO

CREATE TABLE BIBLIOTECARIO (
    id_bibliotecario    NUMBER          PRIMARY KEY,
    nombres             VARCHAR2(100)   NOT NULL,
    apellidos           VARCHAR2(100)   NOT NULL,
    dni                 CHAR(8),
    correo              VARCHAR2(150)   NOT NULL,
    telefono            VARCHAR2(15),
    turno               VARCHAR2(10)    NOT NULL,   -- 'M' = Mañana | 'T' = Tarde | 'N' = Noche
    fecha_contratacion  DATE            DEFAULT SYSDATE,
    estado              VARCHAR2(10)    DEFAULT 'ACTIVO',

    CONSTRAINT uq_biblio_dni    UNIQUE (dni),
    CONSTRAINT uq_biblio_correo UNIQUE (correo),
    CONSTRAINT chk_turno        CHECK (turno  IN ('M','T','N')),
    CONSTRAINT chk_estado_biblio CHECK (estado IN ('ACTIVO','INACTIVO')),
    CONSTRAINT chk_dni_biblio   CHECK (REGEXP_LIKE(dni, '^[0-9]{8}$'))
);

CREATE OR REPLACE TRIGGER TRG_PK_BIBLIOTECARIO
BEFORE INSERT ON BIBLIOTECARIO
FOR EACH ROW
BEGIN
    IF :NEW.id_bibliotecario IS NULL THEN
        :NEW.id_bibliotecario := SEQ_BIBLIOTECARIO.NEXTVAL;
    END IF;
END;
/


-- 9. PRESTAMO

CREATE TABLE PRESTAMO (
    id_prestamo              NUMBER        PRIMARY KEY,
    id_usuario               NUMBER        NOT NULL,
    id_libro                 NUMBER        NOT NULL,
    id_bibliotecario         NUMBER        NOT NULL,
    fecha_prestamo           DATE          DEFAULT SYSDATE,
    estado                   VARCHAR2(10)  DEFAULT 'PRESTADO',

    CONSTRAINT chk_estado_prestamo
        CHECK (estado IN ('PRESTADO','DEVUELTO')),
    CONSTRAINT fk_prestamo_usuario
        FOREIGN KEY (id_usuario)       REFERENCES USUARIO(id_usuario),
    CONSTRAINT fk_prestamo_libro
        FOREIGN KEY (id_libro)         REFERENCES LIBRO(id_libro),
    CONSTRAINT fk_prestamo_biblio
        FOREIGN KEY (id_bibliotecario) REFERENCES BIBLIOTECARIO(id_bibliotecario)
);

CREATE OR REPLACE TRIGGER TRG_PK_PRESTAMO
BEFORE INSERT ON PRESTAMO
FOR EACH ROW
BEGIN
    IF :NEW.id_prestamo IS NULL THEN
        :NEW.id_prestamo := SEQ_PRESTAMO.NEXTVAL;
    END IF;
END;
/


-- 10. DEVOLUCION

CREATE TABLE DEVOLUCION (
    id_devolucion       NUMBER          PRIMARY KEY,
    id_prestamo         NUMBER          NOT NULL,
    id_bibliotecario    NUMBER          NOT NULL,
    fecha_devolucion    DATE            NOT NULL,
    observaciones       VARCHAR2(255),

    CONSTRAINT uq_devolucion_prestamo
        UNIQUE (id_prestamo),                          -- 1 devolución por préstamo
    CONSTRAINT fk_devolucion_prestamo
        FOREIGN KEY (id_prestamo)      REFERENCES PRESTAMO(id_prestamo),
    CONSTRAINT fk_devolucion_biblio
        FOREIGN KEY (id_bibliotecario) REFERENCES BIBLIOTECARIO(id_bibliotecario)
);

CREATE OR REPLACE TRIGGER TRG_PK_DEVOLUCION
BEFORE INSERT ON DEVOLUCION
FOR EACH ROW
BEGIN
    IF :NEW.id_devolucion IS NULL THEN
        :NEW.id_devolucion := SEQ_DEVOLUCION.NEXTVAL;
    END IF;
END;
/



-- 11. MULTA

CREATE TABLE MULTA (
    id_multa            NUMBER          PRIMARY KEY,
    id_prestamo         NUMBER          NOT NULL,
    condicion_libro     VARCHAR2(100),
    monto               NUMBER(10,2)    NOT NULL,
    fecha_pago          DATE,
    estado              VARCHAR2(10)    DEFAULT 'PENDIENTE',

    CONSTRAINT chk_estado_multa
        CHECK (estado IN ('PENDIENTE','PAGADA')),
    CONSTRAINT chk_monto
        CHECK (monto > 0),
    CONSTRAINT uq_multa_prestamo
        UNIQUE (id_prestamo),
    CONSTRAINT fk_multa_prestamo
        FOREIGN KEY (id_prestamo) REFERENCES PRESTAMO(id_prestamo)
);

CREATE OR REPLACE TRIGGER TRG_PK_MULTA
BEFORE INSERT ON MULTA
FOR EACH ROW
BEGIN
    IF :NEW.id_multa IS NULL THEN
        :NEW.id_multa := SEQ_MULTA.NEXTVAL;
    END IF;
END;
/

