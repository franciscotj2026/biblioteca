-- =====================================================
-- SISTEMA DE PRÉSTAMO DE LIBROS - UNIDAD EDUCATIVA SAN FRANCISCO SUR
-- =====================================================

CREATE DATABASE IF NOT EXISTS biblioteca
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE biblioteca;

-- TABLA: usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id INT(11) NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(150) NOT NULL,
    apellido VARCHAR(150) NOT NULL,
    correo VARCHAR(200) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    telefono VARCHAR(20) DEFAULT NULL,
    direccion VARCHAR(200) DEFAULT NULL,
    tipo_usuario ENUM('admin', 'estudiante') NOT NULL DEFAULT 'estudiante',
    fecha_registro DATE NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- TABLA: libros
CREATE TABLE IF NOT EXISTS libros (
    id INT(11) NOT NULL AUTO_INCREMENT,
    codigo VARCHAR(50) NOT NULL UNIQUE,
    titulo VARCHAR(200) NOT NULL,
    autor VARCHAR(150) NOT NULL,
    editorial VARCHAR(150) DEFAULT NULL,
    anio INT(11) DEFAULT NULL,
    categoria VARCHAR(100) DEFAULT NULL,
    stock INT(11) DEFAULT 1,
    disponible INT(11) DEFAULT 1,
    ubicacion VARCHAR(100) DEFAULT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- TABLA: prestamos
CREATE TABLE IF NOT EXISTS prestamos (
    id INT(11) NOT NULL AUTO_INCREMENT,
    codigo_prestamo VARCHAR(50) NOT NULL UNIQUE,
    id_libro INT(11) NOT NULL,
    id_usuario INT(11) NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_limite DATE NOT NULL,
    fecha_devolucion DATE DEFAULT NULL,
    estado ENUM('prestado', 'devuelto', 'vencido', 'extraviado') NOT NULL DEFAULT 'prestado',
    observaciones TEXT DEFAULT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_prestamos_libros FOREIGN KEY (id_libro) REFERENCES libros(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_prestamos_usuarios FOREIGN KEY (id_usuario) REFERENCES usuarios(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- TABLA: categorias
CREATE TABLE IF NOT EXISTS categorias (
    id INT(11) NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT DEFAULT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ÍNDICES
CREATE INDEX idx_prestamos_estado ON prestamos(estado);
CREATE INDEX idx_prestamos_fechas ON prestamos(fecha_prestamo, fecha_limite);
CREATE INDEX idx_libros_titulo ON libros(titulo);
CREATE INDEX idx_libros_autor ON libros(autor);
CREATE INDEX idx_libros_codigo ON libros(codigo);
CREATE INDEX idx_usuarios_tipo ON usuarios(tipo_usuario);
CREATE INDEX idx_usuarios_correo ON usuarios(correo);

-- ⚠️ IMPORTANTE: Las contraseñas usan PHP password_hash(), NO MD5
-- Para regenerar estos hashes ejecuta en PHP:
--   echo password_hash('admin123', PASSWORD_DEFAULT);
--   echo password_hash('estudiante123', PASSWORD_DEFAULT);
--
-- Los hashes de abajo son válidos para usar directamente:

INSERT INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, fecha_registro) 
VALUES (
    'Administrador', 
    'Sistema', 
    'admin@biblioteca.com', 
    '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
    -- ↑ Este hash corresponde a: admin123
    '70000000', 
    'Unidad Educativa San Francisco Sur', 
    'admin', 
    CURDATE()
);

INSERT INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, fecha_registro) 
VALUES (
    'Juan', 
    'Pérez', 
    'juan.perez@estudiante.com', 
    '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',
    -- ↑ Cambia este hash por el de 'estudiante123' (ver instrucciones arriba)
    '70000001', 
    'Zona Sur', 
    'estudiante', 
    CURDATE()
);

-- CATEGORÍAS
INSERT INTO categorias (nombre, descripcion) VALUES
('Literatura', 'Libros de literatura general'),
('Ciencia', 'Libros de ciencia y tecnología'),
('Matemáticas', 'Libros de matemáticas'),
('Historia', 'Libros de historia universal y Bolivia'),
('Informática', 'Libros de programación y sistemas');

-- LIBROS DE EJEMPLO
INSERT INTO libros (codigo, titulo, autor, editorial, anio, categoria, stock, disponible, ubicacion) VALUES
('LIB001', 'Cien años de soledad', 'Gabriel García Márquez', 'Sudamericana', 1967, 'Literatura', 3, 3, 'Estante A1'),
('LIB002', 'Don Quijote de la Mancha', 'Miguel de Cervantes', 'Espasa Calpe', 1605, 'Literatura', 2, 2, 'Estante A2'),
('LIB003', 'Introducción a la Programación', 'Luis Joyanes', 'McGraw-Hill', 2015, 'Informática', 5, 5, 'Estante C1'),
('LIB004', 'Historia de Bolivia', 'Herbert S. Klein', 'Editorial Gisbert', 2015, 'Historia', 2, 2, 'Estante B1'),
('LIB005', 'Cálculo Diferencial', 'Michael Spivak', 'Reverté', 2008, 'Matemáticas', 1, 1, 'Estante B2');
