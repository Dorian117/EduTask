-- =================================================================
-- edutask_nuevas_tablas.sql
-- Nuevas tablas para EduTask - Organizador de Tareas Estudiantiles
-- Ejecutar sobre la base de datos: datosusuario
-- =================================================================

-- ============================================================
-- TABLA: materias
-- ============================================================
CREATE TABLE IF NOT EXISTS materias (
    id_materia  INT          PRIMARY KEY AUTO_INCREMENT,
    nombre      VARCHAR(60)  NOT NULL,
    descripcion VARCHAR(200),
    color       VARCHAR(7)   DEFAULT '#00d4ff',
    idusu       INT          NOT NULL,
    FOREIGN KEY (idusu) REFERENCES usuarios(idusu) ON DELETE CASCADE
);

-- ============================================================
-- TABLA: tareas
-- ============================================================
CREATE TABLE IF NOT EXISTS tareas (
    id_tarea      INT          PRIMARY KEY AUTO_INCREMENT,
    titulo        VARCHAR(100) NOT NULL,
    descripcion   TEXT,
    fecha_entrega DATETIME,
    prioridad     VARCHAR(10)  DEFAULT 'media',
    estado        VARCHAR(15)  DEFAULT 'pendiente',
    id_materia    INT,
    idusu         INT          NOT NULL,
    FOREIGN KEY (id_materia) REFERENCES materias(id_materia) ON DELETE SET NULL,
    FOREIGN KEY (idusu)      REFERENCES usuarios(idusu)     ON DELETE CASCADE
);

-- ============================================================
-- TABLA: examenes
-- ============================================================
CREATE TABLE IF NOT EXISTS examenes (
    id_examen   INT          PRIMARY KEY AUTO_INCREMENT,
    titulo      VARCHAR(100) NOT NULL,
    descripcion TEXT,
    fecha_hora  DATETIME     NOT NULL,
    lugar       VARCHAR(100),
    id_materia  INT,
    idusu       INT          NOT NULL,
    FOREIGN KEY (id_materia) REFERENCES materias(id_materia) ON DELETE SET NULL,
    FOREIGN KEY (idusu)      REFERENCES usuarios(idusu)     ON DELETE CASCADE
);

-- ============================================================
-- TABLA: horario
-- ============================================================
CREATE TABLE IF NOT EXISTS horario (
    id_horario  INT         PRIMARY KEY AUTO_INCREMENT,
    dia_semana  VARCHAR(15) NOT NULL,
    hora_inicio TIME        NOT NULL,
    hora_fin    TIME        NOT NULL,
    aula        VARCHAR(50),
    id_materia  INT,
    idusu       INT         NOT NULL,
    FOREIGN KEY (id_materia) REFERENCES materias(id_materia) ON DELETE SET NULL,
    FOREIGN KEY (idusu)      REFERENCES usuarios(idusu)     ON DELETE CASCADE
);

-- ============================================================
-- TABLA: notificaciones
-- ============================================================
CREATE TABLE IF NOT EXISTS notificaciones (
    id_notificacion INT          PRIMARY KEY AUTO_INCREMENT,
    mensaje         VARCHAR(255) NOT NULL,
    leida           TINYINT(1)   DEFAULT 0,
    fecha_creacion  DATETIME     DEFAULT CURRENT_TIMESTAMP,
    idusu           INT          NOT NULL,
    FOREIGN KEY (idusu) REFERENCES usuarios(idusu) ON DELETE CASCADE
);

-- ============================================================
-- DATOS DE PRUEBA (para idusu = 1)
-- ============================================================

INSERT INTO materias (nombre, descripcion, color, idusu) VALUES
('Matemáticas',   'Cálculo diferencial e integral',      '#ff6b6b', 1),
('Programación',  'Desarrollo de software en Java',      '#00d4ff', 1),
('Base de Datos', 'Diseño y administración de BD',        '#ffd93d', 1),
('Inglés',        'Nivel B2 - comunicación profesional',  '#6bcb77', 1);

INSERT INTO tareas (titulo, descripcion, fecha_entrega, prioridad, estado, id_materia, idusu) VALUES
('Parcial de Cálculo',      'Resolver ejercicios capítulo 5',       '2026-05-20 08:00:00', 'alta',  'pendiente',  1, 1),
('Proyecto Java CRUD',      'Entrega final del proyecto EduTask',   '2026-05-25 23:59:00', 'alta',  'pendiente',  2, 1),
('Normalización BD',        'Llevar a 3FN el modelo Entidad-Relación','2026-05-18 18:00:00','media', 'pendiente',  3, 1),
('Práctica de Verbos',      'Ejercicios irregular verbs página 40', '2026-05-17 20:00:00', 'baja',  'pendiente',  4, 1),
('Informe de Laboratorio',  'Documentar experimentos semana 3',     '2026-05-10 12:00:00', 'media', 'completada', 1, 1);

INSERT INTO examenes (titulo, descripcion, fecha_hora, lugar, id_materia, idusu) VALUES
('Examen Cálculo I',    'Temas: derivadas e integrales',    '2026-05-22 08:00:00', 'Aula 203', 1, 1),
('Parcial Programación','POO y colecciones en Java',        '2026-05-28 10:00:00', 'Lab 104',  2, 1),
('Evaluación BD',       'Consultas SQL avanzadas y vistas', '2026-06-02 14:00:00', 'Aula 301', 3, 1);

INSERT INTO horario (dia_semana, hora_inicio, hora_fin, aula, id_materia, idusu) VALUES
('Lunes',     '07:00:00', '09:00:00', 'Aula 203', 1, 1),
('Lunes',     '09:00:00', '11:00:00', 'Lab 104',  2, 1),
('Martes',    '07:00:00', '09:00:00', 'Aula 301', 3, 1),
('Miercoles', '07:00:00', '09:00:00', 'Aula 203', 1, 1),
('Miercoles', '09:00:00', '11:00:00', 'Lab 104',  2, 1),
('Jueves',    '07:00:00', '09:00:00', 'Aula 301', 3, 1),
('Viernes',   '10:00:00', '12:00:00', 'Aula 105', 4, 1);

INSERT INTO notificaciones (mensaje, leida, idusu) VALUES
('Tarea "Normalización BD" vence mañana',             0, 1),
('Examen de Cálculo I en 6 días',                     0, 1),
('Proyecto Java CRUD: faltan 9 días para la entrega', 0, 1);
