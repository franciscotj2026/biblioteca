-- =====================================================
-- PASO 1: Agregar columna 'curso' a la tabla usuarios
-- =====================================================
ALTER TABLE usuarios ADD COLUMN IF NOT EXISTS curso VARCHAR(10) DEFAULT NULL COMMENT 'Ej: 1A, 2B, 3A';

-- =====================================================
-- PASO 2: Insertar 453 estudiantes con su curso
-- Correo: nombre.apellido@sfs.com
-- Contraseña inicial: número de C.I.
-- =====================================================
USE biblioteca;

INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUCAS', 'ALBINO ARTEAGA', 'lucas.albino@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17286567', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NICOLE AVRIL', 'ALVAREZ SIACARI', 'nicole.alvarez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15323084', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUNIOR JOSETH', 'BECERRA VALDIVIA', 'junior.becerra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15936678', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARIA JULIA', 'CABA GONZALEZ', 'maria.caba@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHOSEP RUSSEL', 'CAMPOS BERNABE', 'jhosep.campos@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14133698', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NOELIA', 'CERON FLORES', 'noelia.ceron@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14560293', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MELISA', 'CERVANTES SEÑA', 'melisa.cervantes@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15185196', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CARLOS DANIEL', 'CHOQUE QUISPE', 'carlos.choque@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16765208', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('VICTORIA', 'CHUMA CORTEZ', 'victoria.chuma@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15580455', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JORDY GARETH', 'CRUZ MENDOZA', 'jordy.cruz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15385704', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CARLOS', 'CRUZ PEDRAZA', 'carlos.cruz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15466621', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MATIAS ZENLU', 'FLORES ALCON', 'matias.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15588044', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SOFIA KATHERIN', 'FUENTES RAMOS', 'sofia.fuentes@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16824984', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUZ DAVIANA DELMIRA', 'GUTIERREZ TERCEROS', 'luz.gutierrez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17433887', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NASARETH EUNICE', 'HERRERA NINA', 'nasareth.herrera@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15586775', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE MANUEL', 'HUANCA SEJAS', 'jose.huanca@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16747017', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LIZETH', 'KALLE PUCHO', 'lizeth.kalle@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16714561', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('AARON DANIEL', 'MAITA GUTIERREZ', 'aaron.maita@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16792268', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('VICTORIA ANGELICA', 'MAMANI TORREZ', 'victoria.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16799273', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUCIANA', 'MAMANI PEÑAFIEL', 'luciana.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14774135', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('GARY', 'MAMANI ANTEZANA', 'gary.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17060364', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUIS MIGUEL', 'MAMANI MONTAÑO', 'luis.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13042307', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('GERALD GAEL', 'MONTAÑO ARTEAGA', 'gerald.montano@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16102533', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHON LEONARDO', 'MOYA VARON', 'jhon.moya@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16960162', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YULIANA', 'ORTIZ PIZARRO', 'yuliana.ortiz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15645391', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANDERSON LIAM', 'PACO ESPINOZA', 'anderson.paco@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16747378', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUCAS', 'PARADA ZARRAGA', 'lucas.parada@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16377683', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MAITHE NICOL', 'PARDO MERIDA', 'maithe.pardo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ARNOLD', 'RAMIREZ CUELLAR', 'arnold.ramirez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15453192', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NEYMAR GUIDO', 'RAMIREZ MOLLO', 'neymar.ramirez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14140489', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BRITHANNY', 'RAMOS MUÑOZ', 'brithanny.ramos@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13208698', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DENILSON', 'RAMOS YALE', 'denilson.ramos@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15742586', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SILVIA', 'ROSALES BARRIOS', 'silvia.rosales@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17110525', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DAVID', 'SANTILLAN VEDIA', 'david.santillan@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14386581', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EMERSON', 'SERRUDO PANTOJA', 'emerson.serrudo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15367645', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NICOL', 'SILVA ESCALIER', 'nicol.silva@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16126658', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('IVER ADAIN', 'ULLOA ONDARZA', 'iver.ulloa@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15135182', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARIMEL', 'VACA CHAVARRIA', 'marimel.vaca@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15831343', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CRISTIAN RAFAEL', 'VALDEZ ERGUETA', 'cristian.valdez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17069936', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('FRANKLIN', 'VEDIA GARCIA', 'franklin.vedia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16186266', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YHAIR', 'VILLAPUMA AGUILERA', 'yhair.villapuma@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16906931', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NANDER', 'YAMBA CHURATA', 'nander.yamba@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16670057', 'U.E. San Francisco Sur', 'estudiante', '1A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SERGIO MARTIN', 'AGUILAR MAMANI', 'sergio.aguilar@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14947646', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NICOLAS ANTONIO', 'ALTAMIRANO JUSTINIANO', 'nicolas.altamirano@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17455873', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RENATA MICHEL', 'AÑEZ OLIVA', 'renata.anez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17062735', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CAMILA', 'BARRETO MAMANI', 'camila.barreto@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15083240', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BIANKA ANELIESE', 'BARRIOS TORREZ', 'bianka.barrios@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14589132', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUIS DAVID', 'BARRIOS TORREZ', 'luis.barrios@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14589131', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NEYDA CRISTINA', 'CABALLERO NAVARRO', 'neyda.caballero@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14808996', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('KEVIN DANIEL', 'CACERES YUCRA', 'kevin.caceres@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16190406', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SARAI', 'COCA SOTO', 'sarai.coca@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15009640', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YARITA LIZETH', 'CRUZ PARACTA', 'yarita.cruz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16795012', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE ANGEL', 'CUTIPA ROCABADO', 'jose.cutipa@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16088470', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEXANDER MATEO', 'FERNANDEZ HEREDIA', 'alexander.fernandez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16361744', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('VICTOR JUNIOR', 'FLORES BARRIOS', 'victor.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14272380', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANDERSON ICARO', 'FLORES CRUZ', 'anderson.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ARIANA', 'GOMEZ VILLAZANTE', 'ariana.gomez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14973590', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN DIEGO', 'HEREDIA CHINO', 'juan.heredia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16013734', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SOFIA VALENTINA', 'HILLMAN JORA', 'sofia.hillman@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14655776', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('THIAGO GAEL', 'HUAYHUA RAMOS', 'thiago.huayhua@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16356037', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('GADIEL AMIR', 'LAURA CHUPUY', 'gadiel.laura@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14779516', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHON FRANCO', 'MARCANI TRIGO', 'jhon.marcani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14274326', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ADRIAN ESTEBAN', 'MONTAÑO CUELLAR', 'adrian.montano@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14354146', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('THIAGO', 'NEGRETE RENGIPO', 'thiago.negrete@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17041743', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('KATHERINE', 'NOVILLO MITA', 'katherine.novillo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14600796', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CAMILETH', 'ORELLANA CHAVEZ', 'camileth.orellana@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13682832', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEXIA', 'PEREIRA CORTEZ', 'alexia.pereira@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15475555', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ADRIANY NAOMY', 'PEREYRA DELGADILLO', 'adriany.pereyra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15424870', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHOSELIN', 'RAMIREZ CONDORI', 'jhoselin.ramirez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16788378', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NATHALIA ROSALIE', 'RIVERA DIAZ', 'nathalia.rivera@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14875286', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EFRAIN', 'RIVERO SAUCEDO', 'efrain.rivero@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17343532', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EDWIN', 'SERRANO VASQUEZ', 'edwin.serrano@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17097705', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEXIS ROLY', 'TARQUI CARI', 'alexis.tarqui@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16788801', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('KELY NICOL', 'TORRES BENAVIDES', 'kely.torres@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14273389', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUCIANA', 'TORREZ PADILLA', 'luciana.torrez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16795722', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NICOL', 'VILLAFAN CORDOVA', 'nicol.villafan@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14972695', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('GABRIELA IRIEL', 'VILLARROEL ARTEAGA', 'gabriela.villarroel@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15758327', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YHESMY MISLEY', 'VIRACA CHAVARRIA', 'yhesmy.viraca@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16697909', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MATEO', 'YUCRA ZAMBRANA', 'mateo.yucra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14935145', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANA PAOLA', 'ZENTENO LLANOS', 'ana.zenteno@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16509332', 'U.E. San Francisco Sur', 'estudiante', '1B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ESEQUIEL', 'CASTRO FRANCO', 'esequiel.castro@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17602709', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LEANDRO', 'ALARCON JUSTINIANO', 'leandro.alarcon@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16204942', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHIRETH RUTH', 'ALMANZA LAIME', 'jhireth.almanza@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16328969', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE ANGEL', 'ALVAREZ SALGUEIRO', 'jose.alvarez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15619167', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ERICK', 'ALVIS RAMOS', 'erick.alvis@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16796135', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YORDY JESUS', 'AÑEZ OLIVA', 'yordy.anez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17062696', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MAILY SARAHI', 'BARRETO PERALTA', 'maily.barreto@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15292825', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEJANDRO', 'BELEIZAN JUANIQUINA', 'alejandro.beleizan@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14307452', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('REBECA', 'CALLAPA VASQUEZ', 'rebeca.callapa@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15479256', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUIZ ENRRIQUE', 'CASUPA ORTIZ', 'luiz.casupa@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13541239', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUZ NATALIA', 'CHAVEZ GUTIERREZ', 'luz.chavez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15238023', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANGELA PATRICIA', 'CLAURE CONTRERAS', 'angela.claure@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15507443', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANER GABRIEL', 'CONDORI GALVAN', 'daner.condori@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15579995', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('GENESIS SARAI', 'CRUZ MENACHO', 'genesis.cruz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15247567', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CARLA', 'DURAN NEGRETE', 'carla.duran@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17515250', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SHINDY LIZARTH', 'FERNANDEZ MARTINEZ', 'shindy.fernandez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16634137', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JORGE ABRAHAM', 'FLORES RODRIGUEZ', 'jorge.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17015762', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EDWARD', 'FOREST LANDIVAR', 'edward.forest@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16839359', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JENNIFER ISABELLA', 'HILLMAN JORA', 'jennifer.hillman@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14655777', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EMILI LILIANA', 'IBARRA PEREZ', 'emili.ibarra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14934988', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ADRIAN', 'JIMENEZ ZAPATA', 'adrian.jimenez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13976487', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEX', 'JORGE HUARACHI', 'alex.jorge@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16211848', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EDALIS', 'MAMANI ARCE', 'edalis.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14826015', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RILVER DAVID', 'MIRANDA ARO', 'rilver.miranda@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16188595', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DIANA MICHELL', 'MONTENEGRO PEÑA', 'diana.montenegro@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17457847', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SEBASTIAN', 'NOGALES SOLARES', 'sebastian.nogales@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14780711', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHOEL SEBASTIAN', 'OBANDO VEIZAGA', 'jhoel.obando@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16598386', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('VICTORIA DENISCE', 'PAREDES RIVERO', 'victoria.paredes@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16997306', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ADRIAN ELVIS', 'PAYE CALLE', 'adrian.paye@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15538104', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CARLOS DANIEL', 'PRADO LOPEZ', 'carlos.prado@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13485608', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LEANDRO HENRIQUE', 'RAMIREZ LUQUE', 'leandro.ramirez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17028927', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DIANA AVRIL', 'RODRIGUEZ CASTRO', 'diana.rodriguez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15952123', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANDREA', 'TARDIO MOIGUE', 'andrea.tardio@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17409088', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MILTON GUSTAVO', 'UZEDA JUANDELA', 'milton.uzeda@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16041878', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('FIDEL', 'ZAMBRANA VILLANUEVA', 'fidel.zambrana@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16318054', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BRENDA LUCERO', 'ZENTENO LLANOS', 'brenda.zenteno@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16509335', 'U.E. San Francisco Sur', 'estudiante', '2A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANNA', 'AGUILAR CALLIZAYA', 'danna.aguilar@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15118778', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YAMIL', 'ARANCIBIA FUNES', 'yamil.arancibia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15038335', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YERI', 'ARDAYA NAVI', 'yeri.ardaya@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16164709', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LEANDRO', 'AYALA CARRANZA', 'leandro.ayala@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16610568', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CHRISTOPHER', 'CALIZAYA BARRIOS', 'christopher.calizaya@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15851003', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DAHIMIR', 'CALIZAYA BARRIOS', 'dahimir.calizaya@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15851052', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ADRIANA', 'CESPEDES VILLARROEL', 'adriana.cespedes@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17628427', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SANTIAGO JORGE', 'CHAVEZ JACINTO', 'santiago.chavez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13335552', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MATHIAS', 'COROMECHI FLORES', 'mathias.coromechi@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14098416', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('OSMAR JHASMANI', 'FERNANDEZ MENDOZA', 'osmar.fernandez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14089577', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('AYLIN YORDANA', 'FLORES HUALLPA', 'aylin.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17182064', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MAYA MICHELL', 'FLORES QUISPE', 'maya.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15466692', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHOELMA ANDREA', 'GANTIER DURAN', 'jhoelma.gantier@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16758485', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ARON', 'GOMEZ SOSA', 'aron.gomez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16681410', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DILAN YAHIR', 'GOMEZ VILLAZANTE', 'dilan.gomez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15615512', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEX ALEJANDRO', 'HUALLPA ANGULO', 'alex.huallpa@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14942298', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOHANN SHAHID', 'HUAYHUA SILVA', 'johann.huayhua@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14810851', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE ANDRES', 'INCLAN ALCOREZA', 'jose.inclan@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14704133', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ADRIANA', 'LARA MONTALVAN', 'adriana.lara@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16279392', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE ARMANDO', 'LEA MAMANI', 'jose.lea@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13110729', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ARLEN', 'MAMANI MACHACA', 'arlen.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17460573', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LING VAIOLET', 'MARCONI CASTILLO', 'ling.marconi@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17011400', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOHANN EDDY', 'MARTINEZ FLORES', 'johann.martinez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14810021', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOAN SEBASTIAN', 'NUÑEZ CASUPA', 'joan.nunez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17141780', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MELANI', 'ORELLANA CHAVEZ', 'melani.orellana@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12840179', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SANTIAGO', 'PACO KAHUANA', 'santiago.paco@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14582581', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MERY JHEAN', 'PACO ZARATE', 'mery.paco@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15600004', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEJANDRA', 'PEREDO QUENTA', 'alejandra.peredo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16568064', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MADISON ANTONELA', 'POU PARDO', 'madison.pou@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15988484', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE MIGUEL', 'RODRIGUEZ ZEBALLOS', 'jose.rodriguez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13172312', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('THAIS KHARINE', 'ROJAS VALERIANO', 'thais.rojas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13204956', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN', 'ROMERO MATURANO', 'juan.romero@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16994112', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHOSELIN', 'SERRUDO BARRIENTOS', 'jhoselin.serrudo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15100773', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NELIDA', 'SERRUDO CARRILLO', 'nelida.serrudo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14725480', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANNA NICOL', 'SULLCA ARICOMA', 'danna.sullca@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13325443', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YULI MICHEL', 'SURCO GUZMAN', 'yuli.surco@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16625117', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MELLANY CAROLINA', 'TAPIA SOLIZ', 'mellany.tapia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16764843', 'U.E. San Francisco Sur', 'estudiante', '2B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANIA', 'ACUÑA HIDALGO', 'dania.acuna@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12950587', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CESAR ANDRES', 'ALARCON JUSTINIANO', 'cesar.alarcon@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16204902', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ARIEL MIGUEL', 'ALCON HUANCA', 'ariel.alcon@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17978116', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANAHY', 'ARICOMA MATIAS', 'anahy.aricoma@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14807921', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MAITE', 'ARUQUIPA QUIROGA', 'maite.aruquipa@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13017745', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARCOS DANIEL', 'AYMURO HUARACHI', 'marcos.aymuro@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14973848', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EMILI', 'CALLE CARDENAS', 'emili.calle@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14807864', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NEIMAR ANTONI', 'CARRILLO CALLISAYA', 'neimar.carrillo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16347789', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHOEL MATIAS', 'CARTAGENA SANABRIA', 'jhoel.cartagena@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14810098', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NATHALY FIORELLA', 'CEGARRA MAITA', 'nathaly.cegarra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12570243', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MATEO', 'ESPINOZA GUARIPA', 'mateo.espinoza@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14159316', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('REYSHEL NAHIBIER', 'FERNANDEZ MARTINEZ', 'reyshel.fernandez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16634093', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOEL FERNANDO', 'FLORES SANCHEZ', 'joel.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16414608', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('KEYLA', 'IBAÑEZ MIRANDA', 'keyla.ibanez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15656729', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EMILIANO', 'LARA MONTALVAN', 'emiliano.lara@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16279417', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ADELBERT FARID', 'MAITA GONZALES', 'adelbert.maita@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16877966', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN CARLOS', 'MAMANI TORRICO', 'juan.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16362424', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANNY ROY', 'MAMANI CHOQUE', 'danny.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16575108', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CARLOS RODRIGO', 'MOIGUE COCA', 'carlos.moigue@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16759029', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MILEYDI', 'MOLINA VALLEJOS', 'mileydi.molina@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16652853', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('IRIS ALISSON', 'MONTAÑO CHAVEZ', 'iris.montano@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13948432', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN MATIAS', 'MOYA VARON', 'juan.moya@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16960505', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MIGUEL', 'NINA PUCHO', 'miguel.nina@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13944695', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE ERNESTO', 'PACHECO CABRERA', 'jose.pacheco@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12762893', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHOJAN ROLANDO', 'PADILLA TARDIO', 'jhojan.padilla@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13287677', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MAIBELYN', 'PEREYRA DELGADILLO', 'maibelyn.pereyra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14746619', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('AIDELINE', 'ROCA PARAPAINO', 'aideline.roca@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14052660', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANDY', 'RODRIGUEZ OBANDO', 'andy.rodriguez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14694081', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BRISSA ESTEFANI', 'RODRIGUEZ HIGUERA', 'brissa.rodriguez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12725715', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SANTIAGO', 'RODRIGUEZ RODRIGUEZ', 'santiago.rodriguez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13338827', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHON MAICOL', 'ROJAS VALERIANO', 'jhon.rojas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12389465', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MIGUEL', 'SERRUDO CARRILLO', 'miguel.serrudo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14725479', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('VEHIMAR ANGEL', 'SUXO MAMANI', 'vehimar.suxo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15408345', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YOISIN', 'TORREZ PADILLA', 'yoisin.torrez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16795730', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE LUIS', 'TUCO QUISPE', 'jose.tuco@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14179750', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ADRIANO SEBASTIAN', 'VARELA IBAÑEZ', 'adriano.varela@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13246594', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUDITH LUCIA', 'VARGAS CHAVEZ', 'judith.vargas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14410741', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN DANIEL', 'VARGAS GUZMAN', 'juan.vargas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14972390', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ERICK', 'VILLAFAN CORDOVA', 'erick.villafan@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '10990352', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANAEL', 'VILLCA ARANCIBIA', 'anael.villca@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16636013', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JENNIFER', 'YUCRA CONDORI', 'jennifer.yucra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15332340', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JESSED', 'ZENTENO ESPINO', 'jessed.zenteno@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14748990', 'U.E. San Francisco Sur', 'estudiante', '3A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DENILZON FELIX', 'APAZA SARATE', 'denilzon.apaza@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16786299', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YOVANNA', 'ARANCIBIA VARGAS', 'yovanna.arancibia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17141754', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DAVINIA', 'CARDENAS BAUTI', 'davinia.cardenas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17100436', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LEONEL', 'CEREZO FONSECA', 'leonel.cerezo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16146379', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARISOL', 'CERON ALDANA', 'marisol.ceron@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17061693', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANIELA BELEN', 'CONDORI QUISPE', 'daniela.condori@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12917836', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BRAYAN', 'CRUZ CONDE', 'brayan.cruz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14808745', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANGEL', 'DIAZ ALVARES', 'angel.diaz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13597248', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUCIANA', 'ESPINOZA GUARIPA', 'luciana.espinoza@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15398203', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JAVIER', 'FERNANDEZ HEREDIA', 'javier.fernandez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16361855', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CARLOS DANIEL', 'FIGUEROA CRUZ', 'carlos.figueroa@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15398585', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARIA ESTELA', 'FLORES ROJAS', 'maria.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16619560', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('UCIEL MOISES', 'FUENTES MAMANI', 'uciel.fuentes@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14326407', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('GARY', 'GABRIEL ORELLANA', 'gary.gabriel@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14772724', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BENJAMIN', 'GONZALES ESPEJO', 'benjamin.gonzales@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15952560', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('FABIANA', 'GONZALES ESPEJO', 'fabiana.gonzales@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15952821', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RODRIGO', 'GUARDIA ROJAS', 'rodrigo.guardia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14681365', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANA BELEN', 'GUZMAN VILLALOBOS', 'ana.guzman@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16344891', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RUTH BELEN', 'HERRERA NINA', 'ruth.herrera@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14773512', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SANTIAGO EMIBAL', 'HUAYNOCA MERUBIA', 'santiago.huaynoca@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15067562', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DIEGO', 'LUIZAGA PALACIOS', 'diego.luizaga@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15411050', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHEYMS ANDERSON', 'MAMANI HUANACO', 'jheyms.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16292917', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOHANN THIAGO', 'MARTINEZ FLORES', 'johann.martinez1@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14811218', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BEELL HEYLLER', 'MEJIA LOPEZ', 'beell.mejia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16367201', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SARAH MIKAELA', 'MELGAREJO MALELE', 'sarah.melgarejo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16186292', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SEBASTIAN', 'ORTIZ PIZARRO', 'sebastian.ortiz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15645450', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('KARINA ISABEL', 'PACHECO CABRERA', 'karina.pacheco@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16789493', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('FERMIN', 'PINTO CHAVEZ', 'fermin.pinto@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15361886', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SEN', 'QUIROGA PARABA', 'sen.quiroga@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15447046', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RAFAEL', 'RAMIREZ MAMANI', 'rafael.ramirez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15410848', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CARLOS DANIEL', 'RIVERA ARROYO', 'carlos.rivera@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14747668', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RUBY', 'ROBLES SERRANO', 'ruby.robles@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14387828', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANDRES ALEJANDRO', 'ROJAS VALDEZ', 'andres.rojas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16535749', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JAROL ARON', 'SALVATIERRA PARRA', 'jarol.salvatierra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16410641', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ARISA', 'SANABRIA CALDERON', 'arisa.sanabria@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14968555', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MIGUEL ANGEL', 'SERRUDO CHOQUE', 'miguel.serrudo1@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14771906', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ARELI', 'SUAREZ BAZAN', 'areli.suarez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15581310', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('VIANCA DAVINIA', 'TARQUI CARI', 'vianca.tarqui@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16788817', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CLAUDIA EUGENIA', 'VARGAS GUZMAN', 'claudia.vargas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14972389', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ARELY', 'VASQUEZ MAMANI', 'arely.vasquez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14932368', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CARLOS ANDRES', 'VILLAPUMA AGUILERA', 'carlos.villapuma@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15033396', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CHRISTIAN', 'VILLARROEL ARTEAGA', 'christian.villarroel@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15758410', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('GENESIS YULIANA', 'ZULETA OLIVERA', 'genesis.zuleta@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17091237', 'U.E. San Francisco Sur', 'estudiante', '3B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSUE', 'ACHACATA SERRUDO', 'josue.achacata@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16296997', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEXANDER', 'AQUINO YARHUI', 'alexander.aquino@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14571490', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SANTIAGO', 'ARCOMA CHOQUE', 'santiago.arcoma@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14810963', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUZ MASSIEL', 'ARENA GUTIERREZ', 'luz.arena@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15485992', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JESSICA JEANNINE', 'AVILA VARGAS', 'jessica.avila@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14496205', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('HANS JOHAN', 'BASCOPE TITO', 'hans.bascope@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14141082', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EDWAR GABRIEL', 'CARDENAS CUELLAR', 'edwar.cardenas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14412032', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ELIANE', 'CESPEDES TERRAZAS', 'eliane.cespedes@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14316815', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DARLYNG DANIELA', 'COCA CASANOVA', 'darlyng.coca@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15116662', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YISSEL ADRIANI', 'CRUZ MENDOZA', 'yissel.cruz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15385601', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MICHEL', 'DURAN NEGRETE', 'michel.duran@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17515267', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NOEL JHASMANY', 'FUENTES RAMOS', 'noel.fuentes@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14807604', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('INDHIRA', 'GALINDO MONTAÑO', 'indhira.galindo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14989782', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('GASTON EDEN', 'GARCIA CANAZA', 'gaston.garcia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '11376570', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LYAM OMAR', 'IBARRA PEREZ', 'lyam.ibarra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14934137', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NADIA JAZMIN', 'LAZARTE EVANGELISTA', 'nadia.lazarte@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '11397109', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEJANDRO', 'LOPEZ ESTRADA', 'alejandro.lopez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14728400', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUZ JOHANA', 'MENDEZ ROMERO', 'luz.mendez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14249309', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CLAUDIA', 'MIRANDA LLAVETA', 'claudia.miranda@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13505099', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CARLOS ENRRIQUE', 'NOE AQUINO', 'carlos.noe@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14474303', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEJANDRO', 'NOGALES SOLARES', 'alejandro.nogales@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14780709', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JADIEL', 'PEÑARANDA ROCHA', 'jadiel.penaranda@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12599300', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN PABLO', 'PRADO LOPEZ', 'juan.prado@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '11382654', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ADRIANA', 'QUIROZ LIZARRAGA', 'adriana.quiroz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16136031', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RONALD ERWIN', 'QUISPE QUISPE', 'ronald.quispe@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14086974', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SAUL ALEJANDRO', 'RIOS BRAVO', 'saul.rios@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15097599', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ARIANE', 'RIVERO YOMEYE', 'ariane.rivero@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16047730', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHORDY', 'RODRIGUEZ CONDORI', 'jhordy.rodriguez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14728255', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LIZED', 'ROSA BARRIOS', 'lized.rosa@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13454604', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YAHAIRA JHERLY', 'SORUCO VEGA', 'yahaira.soruco@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16194902', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE MIGUEL', 'TICONA CARI', 'jose.ticona@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13337235', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MILAN', 'UÑO LEON', 'milan.uno@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13110566', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN PABLO', 'VEIZAGA ARROSTI', 'juan.veizaga@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14771124', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MICAELA', 'VELA GOMEZ', 'micaela.vela@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14410758', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARIA RENE', 'YUCRA CARDENAS', 'maria.yucra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010648', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANIELA', 'ZARATE MENDEZ', 'daniela.zarate@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12794147', 'U.E. San Francisco Sur', 'estudiante', '4A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BRUNO JAVIER', 'ALARCON JUSTINIANO', 'bruno.alarcon@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16204922', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN CARLOS', 'ARANCIBIA RAMIREZ', 'juan.arancibia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15259481', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('IVONE JOHANA', 'COLQUE HUARACHI', 'ivone.colque@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15745439', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUCAS', 'COROMECHI FLORES', 'lucas.coromechi@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14098415', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE DANIEL', 'CRUZ CONDE', 'jose.cruz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14808746', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE DARWIN', 'DORADO CESPEDES', 'jose.dorado@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14325454', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SHIOMARA ANGELA', 'DURAN CLAURE', 'shiomara.duran@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16317582', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHON BEYMAR', 'ELAFAYA VELA', 'jhon.elafaya@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15604689', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANJHELINA JHOLIE', 'ESPINOZA SALAZAR', 'anjhelina.espinoza@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14379501', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JESUS SANTIAGO', 'ESTRADA MOLINA', 'jesus.estrada@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15335551', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DAVID ANDERSON', 'FLORES GONZALES', 'david.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14473242', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BEIMAR YOVIN', 'GARCIA MAMANI', 'beimar.garcia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14660824', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DABNE ELIZABETH', 'GARCIA VILLCA', 'dabne.garcia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13291058', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ESTHER BELEN', 'IBARRA GIL', 'esther.ibarra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14873974', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE CARLO', 'MELGAR ARTEAGA', 'jose.melgar@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15691385', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ROSARIO FANNY ANAHI', 'NAVARRO ALGARAÑAZ', 'rosario.navarro@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14771439', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LIZ BANIA', 'NINA NINA', 'liz.nina@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14825412', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('HEIDY CAMILA', 'NOGALES CHORE', 'heidy.nogales@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15387880', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARIA JOSE', 'PEÑA LOPEZ', 'maria.pena@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '11399706', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ROGER MANUEL', 'POMA GUTIERREZ', 'roger.poma@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14138010', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOAN JAVIER', 'RODRIGUEZ CAMPOS', 'joan.rodriguez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14327407', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MATIAS', 'ROJAS SUAREZ', 'matias.rojas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9785234', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RENATO', 'SARABIA FRIGOLI', 'renato.sarabia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16927744', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('WIDEN', 'SAUCEDO CLAVIJO', 'widen.saucedo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14726836', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ARIEL DAVID', 'SOLIZ CHARCAS', 'ariel.soliz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17342121', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MILDER', 'UÑO LEON', 'milder.uno@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13110565', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RUBY JAZMIN', 'VACA ESPIRITU', 'ruby.vaca@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14746005', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANUVIA ABRIL', 'VELARDE ARGOTE', 'danuvia.velarde@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14723057', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YUDITH', 'VILLEGAS QUISPE', 'yudith.villegas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14747486', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANIELA', 'VIRHUEZ SAAVEDRA', 'daniela.virhuez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15193667', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN DANIEL', 'ZARATE GUTIERREZ', 'juan.zarate@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13030464', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE WILLAM', 'ZARATE GUTIERREZ', 'jose.zarate@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13030465', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANIEL', 'ZERNA GABRIEL', 'daniel.zerna@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16821572', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CARLA', 'ZULETA TITIRICO', 'carla.zuleta@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15096512', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARIA FERNANDA', 'ZURITA YUCRA', 'maria.zurita@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14810011', 'U.E. San Francisco Sur', 'estudiante', '4B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DAYANA', 'ACUÑA HIDALGO', 'dayana.acuna@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12950424', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MIGUEL MATIAS', 'ALARCON JUSTINIANO', 'miguel.alarcon@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16204881', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE DANIEL', 'ARTEAGA MAMANI', 'jose.arteaga@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14470607', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('VIANKA ABIGAIL', 'BERNABE VARGAS', 'vianka.bernabe@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15362392', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN ALFREDO', 'CABALLERO FIGUEROA', 'juan.caballero@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13705264', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ELIAS', 'CALLAPA VASQUEZ', 'elias.callapa@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14811478', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARISOL', 'CATARI CATARI', 'marisol.catari@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14122244', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('VILMA', 'CERON ALDANA', 'vilma.ceron@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '11337077', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEJANDRA', 'CESARY ZABALA', 'alejandra.cesary@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14386165', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARIANA', 'CHOQUE QUISPE', 'mariana.choque@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16765188', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('FERNANDA', 'COAQUIRA YAPURA', 'fernanda.coaquira@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14661485', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('FABIANA DIANDRA', 'CONTRERAS FERNANDEZ', 'fabiana.contreras@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13306944', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LEYRE JAZMIN', 'CRUZ MENDOZA', 'leyre.cruz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15385570', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RUBEN', 'CUELLAR CUELLAR', 'ruben.cuellar@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16286282', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YHAILIN', 'CUELLAR VARGAS', 'yhailin.cuellar@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13615704', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MIJAEL ROYER', 'CUTILE AYAVIRI', 'mijael.cutile@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12830745', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('KEYLA LILI', 'DAZA BARJA', 'keyla.daza@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13370789', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('WILLIAN', 'DIAZ ZARATE', 'willian.diaz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14248479', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JULIO CESAR', 'ESPINDOLA SOSSA', 'julio.espindola@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13546440', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NAYERLI', 'FLORES CONDE', 'nayerli.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14808874', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YOSBANIA', 'GARCIA PUCHO', 'yosbania.garcia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '10405766', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YARITZA', 'HURTADO AMPUERO', 'yaritza.hurtado@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010977', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EDGAR MATTEO', 'LOPEZ ZAMORANO', 'edgar.lopez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15546979', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('KEVIN LORENZO', 'MAMANI HUANCA', 'kevin.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14626273', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EVER AXEL', 'MAMANI MAMANI', 'ever.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15215724', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DAVID', 'MARTINEZ DELGADO', 'david.martinez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15336101', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ORLANDO GABRIEL', 'MARTINEZ BENAVIDEZ', 'orlando.martinez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '10350694', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('VERONICA', 'NINA CACHI', 'veronica.nina@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13985777', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('PAOLA ANDREA', 'PACENCIO RAMIREZ', 'paola.pacencio@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '11395401', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN CARLOS', 'PAZ ROMERO', 'juan.paz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13985474', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CAMILA SOLANGEL', 'RIMBA CHILO', 'camila.rimba@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16799448', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BELEN', 'RIOS PANIAGUA', 'belen.rios@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13975751', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DIANA', 'SALAZAR GUZMAN', 'diana.salazar@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14354024', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ADRIANA', 'SAUCEDO CLAVIJO', 'adriana.saucedo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9852075', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RUTH', 'TORRICO CABRERA', 'ruth.torrico@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12371454', 'U.E. San Francisco Sur', 'estudiante', '5A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DEYMAR EDENILSON', 'ALCON HUANCA', 'deymar.alcon@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '11100672', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DARIO', 'ALVAREZ MORON', 'dario.alvarez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13270088', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEJANDRO', 'BARRIGA VASQUEZ', 'alejandro.barriga@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13501759', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YURENA MARIELY', 'CLAURE CONTRERAS', 'yurena.claure@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13484678', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NOEMI', 'CRUZ ESTEVEZ', 'noemi.cruz@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14726142', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CIOMARA BELEN', 'FORONDA FLORES', 'ciomara.foronda@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14472897', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NELSON SAMUEL', 'GAMARRA CONDORI', 'nelson.gamarra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13778956', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YOSSELIN', 'GARCIA CHURQUI', 'yosselin.garcia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14930622', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JULIANE AIME', 'GODOY QUINTANA', 'juliane.godoy@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15546948', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANDRES', 'GONZALES ESPEJO', 'andres.gonzales@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15625346', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CRISTOPHER BRENAD', 'GONZALES PARADA', 'cristopher.gonzales@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16901178', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEJANDRO', 'HUANCA UGARTE', 'alejandro.huanca@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12920906', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHOEL', 'HUMANA ANZE', 'jhoel.humana@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14660581', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LAURA JHULIANA', 'MAMANI TORRICO', 'laura.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16362356', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ASHLEY ESTRELLA', 'MAMANI FERNANDEZ', 'ashley.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13992267', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEJANDRA NICOL', 'MENDOZA MAMANI', 'alejandra.mendoza@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12765538', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DILAN', 'NEGRETE RENGIPO', 'dilan.negrete@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14692253', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JULIO CESAR', 'NUÑEZ IBARRA', 'julio.nunez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14408081', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LISBETH', 'OLLISCO OLLISCO', 'lisbeth.ollisco@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13409840', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YANDI NAOMI', 'PACHECO COPAJA', 'yandi.pacheco@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE FERNANDO', 'PALMIERI SOLIZ', 'jose.palmieri@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16056211', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SANDRELINE ANGELA', 'PAREDES RIVERO', 'sandreline.paredes@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13705262', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ARIEL', 'PEÑARANDA RAMIREZ', 'ariel.penaranda@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14087286', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANIELA CESILIA', 'PEREDO QUENTA', 'daniela.peredo@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16366830', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('GABRIELA SOLEDAD', 'RIMBA CHILO', 'gabriela.rimba@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16799415', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SANTIAGO', 'RIVERO ARTEAGA', 'santiago.rivero@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16177837', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARIANELA', 'ROJAS ESPINOZA', 'marianela.rojas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '11387835', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YOLI RAQUEL', 'TERCEROS CUELLAR', 'yoli.terceros@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16331828', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANYELINE', 'TORRES CERVANTES', 'anyeline.torres@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14472566', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANDRES ELIAS', 'TORREZ CANAVIRI', 'andres.torrez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14876291', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('EDSON', 'VALENCIA CALLE', 'edson.valencia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13014755', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YAIDY', 'VEGA ROSALES', 'yaidy.vega@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14471803', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSE MARIA', 'VERA LINARES', 'jose.vera@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14466139', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BRAYAN HARAGON', 'YUCRA PEREIRA', 'brayan.yucra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16898560', 'U.E. San Francisco Sur', 'estudiante', '5B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN SILVER', 'AQUINO BEJARANO', 'juan.aquino@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010686', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('FERNANDA', 'AQUINO YARHUI', 'fernanda.aquino@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14570873', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SOFIA', 'ARCOMA CHOQUE', 'sofia.arcoma@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14810962', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JULIO BENJAMIN', 'CALIZAYA SEGURONDO', 'julio.calizaya@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15464532', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BRANKO DANIEL', 'CARDENAS CUELLAR', 'branko.cardenas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14694205', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOAN MAIKEL', 'CASTRO MONTERO', 'joan.castro@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010833', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ROMMEL JIMMY', 'ESCOBAR ORIAS', 'rommel.escobar@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12444791', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SAID ARON', 'ESPINOZA FUENTES', 'said.espinoza@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16323242', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SHIRLEY YULIANA', 'FLORES ROJAS', 'shirley.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16619537', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('TAMARA KETHERYN', 'FUENTES RAMOS', 'tamara.fuentes@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14807606', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JULIO CESAR', 'GARCIA MOLINA', 'julio.garcia@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14694932', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('HELEN', 'HERRERA TARACHI', 'helen.herrera@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14474237', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JAVIER', 'HUALLPA VILLCA', 'javier.huallpa@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13655931', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('BRENDA MARIANA', 'HUANACO SACA', 'brenda.huanaco@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010787', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RUTH CAROL', 'IRAHOLA MENDOZA', 'ruth.irahola@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14809004', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARK JOSUE', 'LOPEZ OLLISCO', 'mark.lopez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15269259', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANTONIO', 'MALDONADO FLORES', 'antonio.maldonado@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13501525', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEXANDER', 'MAMANI MAMANI', 'alexander.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13729017', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ISABEL', 'MANUEL FLORES', 'isabel.manuel@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010980', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('GUILLERMO ANGEL', 'NAVARRO ALGARAÑAZ', 'guillermo.navarro@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010981', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('IVON STEFANY', 'NUÑEZ CASUPA', 'ivon.nunez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15466676', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NICOL', 'PEÑAFIEL MAMANI', 'nicol.penafiel@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14140368', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOEL MAURICIO', 'RAMIREZ MAMANI', 'joel.ramirez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14136740', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANIEL', 'RAMIREZ RAMIREZ', 'daniel.ramirez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9796280', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NEFTALI FERNANDA', 'RIVERO TAPIA', 'neftali.rivero@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010808', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('HELEN', 'RODRIGUEZ HIGUERA', 'helen.rodriguez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12725758', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DIEGO', 'ROMAN MONTAÑO', 'diego.roman@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9583277', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RICARDO', 'SAAVEDRA HINOJOSA', 'ricardo.saavedra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14811745', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DANIELA', 'SALVATIERRA MAMANI', 'daniela.salvatierra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16623951', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JOSEPH', 'SEPULVEDA ROJAS', 'joseph.sepulveda@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010711', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARIA AGUSTINA', 'TERRAZAS MORALES', 'maria.terrazas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14099028', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NAYERLI', 'TORRES SERRUDO', 'nayerli.torres@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010974', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHON JAIRO', 'TORRES BENAVIDES', 'jhon.torres@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9668556', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JADE KAMILA', 'UÑO LEON', 'jade.uno@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13110567', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ESMERALDA', 'YUCRA CONDORI', 'esmeralda.yucra@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15332375', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('GEOVANNA', 'ZARATE GARCIA', 'geovanna.zarate@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9824815', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('PAOLA', 'ZARATE MENDEZ', 'paola.zarate@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12794506', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('STEFANY GISETT', 'ZULETA OLIVERA', 'stefany.zuleta@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17091270', 'U.E. San Francisco Sur', 'estudiante', '6A', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SHADIA MARBEL', 'ALVIS RAMOS', 'shadia.alvis@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '11341342', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('STEPHANY MISHELL', 'AMUTARY ARIAS', 'stephany.amutary@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13705673', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NAYELI RILDA', 'APAZA APAZA', 'nayeli.apaza@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010687', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RODRIGO', 'CALLE CARDENAS', 'rodrigo.calle@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15082604', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('REINA LILIANA', 'CASUPA ORTIZ', 'reina.casupa@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9829688', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YESSICA', 'CHAMBI QUISPE', 'yessica.chambi@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15134734', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CRISTIANO RONALDO', 'COLQUE ESQUIVEL', 'cristiano.colque@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13943494', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('KEVIN DANIEL', 'COLQUE HUARACHI', 'kevin.colque@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15282839', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JANY MARIEL', 'CORTEZ MEJIA', 'jany.cortez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15719818', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CLAUDIA ANDREA', 'CUELLAR ZELAYA', 'claudia.cuellar@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9824739', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ALEXANDER', 'CUELLAR VARGAS', 'alexander.cuellar@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13615703', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('VALERIA', 'ESTRADA MOLINA', 'valeria.estrada@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '11347145', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHONATAN BISMAR', 'FLORES PUCHO', 'jhonatan.flores@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13634400', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ROMINA', 'LEAÑOS GARCIA', 'romina.leanos@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13638133', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANDERSON MAURO', 'MAMANI MAMANI', 'anderson.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15269162', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHON JHAIMER', 'MAMANI HUANACO', 'jhon.mamani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13702637', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('AYMAR NICOL', 'MARCANI TRIGO', 'aymar.marcani@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14274325', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANABEL', 'MARQUEZ QUEVEDO', 'anabel.marquez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14776930', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DOMINIC LUCIANO', 'MARTINEZ BENAVIDEZ', 'dominic.martinez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '10350665', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LUZ HELEN', 'MAYTA MAMANI', 'luz.mayta@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '11346265', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CAMILA', 'MENDOZA SOLIZ', 'camila.mendoza@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16764814', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('YISEL', 'NAVA ROJAS', 'yisel.nava@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16640569', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('LEYSY YAZMIN', 'NOGALES CHORE', 'leysy.nogales@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13907613', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ASHLEY NATASHA', 'PEÑARANDA ROCHA', 'ashley.penaranda@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '12598734', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NEICY', 'PEÑARANDA GARCIA', 'neicy.penaranda@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9824814', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MARIA VALERIA', 'PEREZ CASANOVA', 'maria.perez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JHOEL ESTID', 'PEREZ VALDEZ', 'jhoel.perez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13547468', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('NELIDA', 'PUCHO COCA', 'nelida.pucho@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13122746', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CRISTHIAN MIGUEL', 'RIVERO ARTEAGA', 'cristhian.rivero@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15270897', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('ANGELES GRACIELA', 'SEPULVEDA ROJAS', 'angeles.sepulveda@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14010840', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('DAINA RUTH', 'SUAREZ MORATO', 'daina.suarez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '17042600', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('SAMUEL', 'TARACHI ARANDIA', 'samuel.tarachi@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14689778', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MAYLEN', 'TORREZ PADILLA', 'maylen.torrez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '16861239', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('MAITE', 'VARGAS ENCINAS', 'maite.vargas@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '9807120', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('CELIA SELENA', 'VASQUEZ ORTEGA', 'celia.vasquez@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '14656032', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('JUAN DANIEL', 'VERA FLORES', 'juan.vera@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '13635663', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());
INSERT IGNORE INTO usuarios (nombre, apellido, correo, password, telefono, direccion, tipo_usuario, curso, fecha_registro)
VALUES ('RICHARD', 'ZULETA TITIRICO', 'richard.zuleta@sfs.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '15096442', 'U.E. San Francisco Sur', 'estudiante', '6B', CURDATE());

-- ✅ Total: 453 estudiantes
-- Después importar, ejecutar actualizar_ci_passwords.php