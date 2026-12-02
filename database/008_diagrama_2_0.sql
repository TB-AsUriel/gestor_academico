-- 008_diagrama_2_0.sql
-- Migración a Diagrama 2.0 (normalizado para ser funcional)
USE gestor_academico;
SET FOREIGN_KEY_CHECKS = 0;
START TRANSACTION;

-- Respaldos (crear si existen)
DROP TABLE IF EXISTS _bak_areas; CREATE TABLE _bak_areas AS SELECT * FROM AREAS;
DROP TABLE IF EXISTS _bak_carreras; CREATE TABLE _bak_carreras AS SELECT * FROM CARRERAS;
DROP TABLE IF EXISTS _bak_materias; CREATE TABLE _bak_materias AS SELECT * FROM MATERIAS;
DROP TABLE IF EXISTS _bak_alumnos; CREATE TABLE _bak_alumnos AS SELECT * FROM ALUMNOS;
DROP TABLE IF EXISTS _bak_docentes; CREATE TABLE _bak_docentes AS SELECT * FROM DOCENTES;
DROP TABLE IF EXISTS _bak_dpa; CREATE TABLE _bak_dpa AS SELECT * FROM datos_personales_alumno;
DROP TABLE IF EXISTS _bak_dpd; CREATE TABLE _bak_dpd AS SELECT * FROM datos_personales_docente;
DROP TABLE IF EXISTS _bak_grupos; CREATE TABLE _bak_grupos AS SELECT * FROM GRUPOS;
DROP TABLE IF EXISTS _bak_hist_al; CREATE TABLE _bak_hist_al AS SELECT * FROM HISTORIAL_ALUMNOS;
DROP TABLE IF EXISTS _bak_hist_doc; CREATE TABLE _bak_hist_doc AS SELECT * FROM HISTORIAL_DOCENTES;
DROP TABLE IF EXISTS _bak_horarios; CREATE TABLE _bak_horarios AS SELECT * FROM HORARIOS;
DROP TABLE IF EXISTS _bak_kardex; CREATE TABLE _bak_kardex AS SELECT * FROM KARDEXS;
DROP TABLE IF EXISTS _bak_reticulas; CREATE TABLE _bak_reticulas AS SELECT * FROM RETICULAS;
DROP TABLE IF EXISTS _bak_usuarios; CREATE TABLE _bak_usuarios AS SELECT * FROM USUARIOS;
DROP TABLE IF EXISTS _bak_edificios; CREATE TABLE _bak_edificios AS SELECT * FROM EDIFICIOS;

DROP TABLE IF EXISTS HOR_MA;
DROP TABLE IF EXISTS RET_MA;
DROP TABLE IF EXISTS HORARIOS;
DROP TABLE IF EXISTS KARDEX;
DROP TABLE IF EXISTS KARDEXS;
DROP TABLE IF EXISTS INSCRIPCION;
DROP TABLE IF EXISTS HISTORIAL_ALUMNOS;
DROP TABLE IF EXISTS GRUPOS;
DROP TABLE IF EXISTS RETICULAS;
DROP TABLE IF EXISTS HISTORIAL_DOCENTES;
DROP TABLE IF EXISTS DATOS_PERSONALES_ALUMNOS;
DROP TABLE IF EXISTS DATOS_PERSONALES_DOCENTES;
DROP TABLE IF EXISTS datos_personales_alumno;
DROP TABLE IF EXISTS datos_personales_docente;
DROP TABLE IF EXISTS USUARIOS;
DROP TABLE IF EXISTS AULAS;
DROP TABLE IF EXISTS EDIFICIOS;
DROP TABLE IF EXISTS ALUMNOS;
DROP TABLE IF EXISTS DOCENTES;
DROP TABLE IF EXISTS MATERIAS;
DROP TABLE IF EXISTS CARRERAS;
DROP TABLE IF EXISTS AREAS;

CREATE TABLE AREAS (
  id_area_rol INT(11) NOT NULL AUTO_INCREMENT,
  nombre_area VARCHAR(30) NOT NULL,
  poblacion INT(5) NULL,
  PRIMARY KEY (id_area_rol)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE DOCENTES (
  matricula_trabajador INT(11) NOT NULL,
  nombre VARCHAR(30) NOT NULL,
  snombre VARCHAR(30) NULL,
  apellido_paterno VARCHAR(30) NOT NULL,
  apellido_materno VARCHAR(30) NULL,
  genero ENUM('H','M') NOT NULL,
  fecha_nacimiento DATE NOT NULL,
  PRIMARY KEY (matricula_trabajador)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE CARRERAS (
  clave_carrera VARCHAR(30) NOT NULL,
  nombre_carrera VARCHAR(30) NOT NULL,
  plan_estudios VARCHAR(30) NULL,
  total_creditos INT(15) NOT NULL,
  PRIMARY KEY (clave_carrera)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE MATERIAS (
  clave_materia INT(11) NOT NULL AUTO_INCREMENT,
  nombre_materia VARCHAR(30) NOT NULL,
  creditos INT(5) NOT NULL,
  horas_teoricas INT(10) NULL,
  horas_practicas INT(10) NULL,
  semestre_recomendado INT(5) NULL,
  tipo_materia VARCHAR(30) NULL,
  clave_materia_recur INT(11) NULL,
  PRIMARY KEY (clave_materia),
  CONSTRAINT fk_materias_recur FOREIGN KEY (clave_materia_recur) REFERENCES MATERIAS(clave_materia) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE AULAS (
  no_aula INT(11) NOT NULL AUTO_INCREMENT,
  nombre_aula VARCHAR(30) NOT NULL,
  tipo ENUM('laboratorio','salon','auditorio') NOT NULL,
  capacidad INT(5) NOT NULL,
  PRIMARY KEY (no_aula),
  UNIQUE KEY uq_aulas_nombre (nombre_aula)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE ALUMNOS (
  numero_control INT(11) NOT NULL,
  nombre VARCHAR(30) NOT NULL,
  snombre VARCHAR(30) NULL,
  apellido_paterno VARCHAR(30) NOT NULL,
  apellido_materno VARCHAR(30) NULL,
  anio_ingreso INT(5) NOT NULL,
  fecha_nacimiento DATE NOT NULL,
  genero ENUM('H','M') NOT NULL,
  semestre_actual INT(5) NOT NULL,
  creditos_acumulados INT(5) NOT NULL DEFAULT 0,
  estatus ENUM('ACTIVO','BAJA','BAJA_EXTRA') NOT NULL,
  fk_clave_carrera VARCHAR(30) NOT NULL,
  PRIMARY KEY (numero_control),
  CONSTRAINT fk_alumnos_carrera FOREIGN KEY (fk_clave_carrera) REFERENCES CARRERAS(clave_carrera) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE DATOS_PERSONALES_ALUMNOS (
  id_datos_personales_alumno INT(11) NOT NULL AUTO_INCREMENT,
  Uk_correo_institucional VARCHAR(30) NOT NULL,
  Uk_telefono VARCHAR(30) NOT NULL,
  calle VARCHAR(30) NOT NULL,
  colonia VARCHAR(30) NOT NULL,
  no_exterior VARCHAR(30) NOT NULL,
  no_interior VARCHAR(30) NULL,
  codigo_postal VARCHAR(10) NOT NULL,
  municipio VARCHAR(30) NOT NULL,
  estado VARCHAR(30) NOT NULL,
  Uk_Fk_numero_control INT(11) NOT NULL,
  PRIMARY KEY (id_datos_personales_alumno),
  UNIQUE KEY uq_dpa_correo (Uk_correo_institucional),
  UNIQUE KEY uq_dpa_telefono (Uk_telefono),
  UNIQUE KEY uq_dpa_alumno (Uk_Fk_numero_control),
  CONSTRAINT fk_dpa_alumno FOREIGN KEY (Uk_Fk_numero_control) REFERENCES ALUMNOS(numero_control) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE DATOS_PERSONALES_DOCENTES (
  id_datos_personales_docente INT(11) NOT NULL AUTO_INCREMENT,
  Uk_correo_institucional VARCHAR(30) NOT NULL,
  Uk_telefono VARCHAR(30) NOT NULL,
  calle VARCHAR(30) NOT NULL,
  colonia VARCHAR(30) NOT NULL,
  no_exterior VARCHAR(30) NOT NULL,
  no_interior VARCHAR(30) NULL,
  codigo_postal VARCHAR(10) NOT NULL,
  municipio VARCHAR(30) NOT NULL,
  estado VARCHAR(30) NOT NULL,
  Uk_Fk_matricula_trabajador INT(11) NOT NULL,
  PRIMARY KEY (id_datos_personales_docente),
  UNIQUE KEY uq_dpd_correo (Uk_correo_institucional),
  UNIQUE KEY uq_dpd_telefono (Uk_telefono),
  UNIQUE KEY uq_dpd_docente (Uk_Fk_matricula_trabajador),
  CONSTRAINT fk_dpd_docente FOREIGN KEY (Uk_Fk_matricula_trabajador) REFERENCES DOCENTES(matricula_trabajador) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE HISTORIAL_DOCENTES (
  id_historial INT(11) NOT NULL AUTO_INCREMENT,
  tipo ENUM('Admin','Docente') NOT NULL,
  fecha_inicio DATE NOT NULL,
  fecha_fin DATE NULL,
  estatus VARCHAR(30) NULL,
  Fk_id_rol INT(11) NOT NULL,
  Fk_matricula_trabajador INT(11) NOT NULL,
  PRIMARY KEY (id_historial),
  KEY idx_hd_rol (Fk_id_rol),
  KEY idx_hd_doc (Fk_matricula_trabajador),
  CONSTRAINT fk_hd_area FOREIGN KEY (Fk_id_rol) REFERENCES AREAS(id_area_rol) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_hd_docente FOREIGN KEY (Fk_matricula_trabajador) REFERENCES DOCENTES(matricula_trabajador) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE RETICULAS (
  clave_reticula INT(11) NOT NULL AUTO_INCREMENT,
  plan_estudios VARCHAR(30) NOT NULL,
  semestre INT(10) NOT NULL,
  creditos INT(10) NOT NULL,
  cadena_materia VARCHAR(30) NOT NULL,
  PRIMARY KEY (clave_reticula)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE RET_MA (
  id_reticula_materia INT(11) NOT NULL AUTO_INCREMENT,
  Fk_clave_materia INT(11) NOT NULL,
  Fk_clave_reticula INT(11) NOT NULL,
  PRIMARY KEY (id_reticula_materia),
  KEY idx_retma_mat (Fk_clave_materia),
  KEY idx_retma_ret (Fk_clave_reticula),
  CONSTRAINT fk_retma_materia FOREIGN KEY (Fk_clave_materia) REFERENCES MATERIAS(clave_materia) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_retma_reticula FOREIGN KEY (Fk_clave_reticula) REFERENCES RETICULAS(clave_reticula) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE GRUPOS (
  clave_grupo INT(11) NOT NULL AUTO_INCREMENT,
  cupo INT(3) NOT NULL,
  Fk_clave_materia INT(11) NOT NULL,
  Fk_matricula_trabajador INT(11) NOT NULL,
  PRIMARY KEY (clave_grupo),
  KEY idx_grupo_mat (Fk_clave_materia),
  KEY idx_grupo_doc (Fk_matricula_trabajador),
  CONSTRAINT fk_grupos_materia FOREIGN KEY (Fk_clave_materia) REFERENCES MATERIAS(clave_materia) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_grupos_docente FOREIGN KEY (Fk_matricula_trabajador) REFERENCES DOCENTES(matricula_trabajador) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE INSCRIPCION (
  id_calificacion_final INT(11) NOT NULL AUTO_INCREMENT,
  calificacion_ordinaria DECIMAL(5,2) NULL,
  calificacion_segunda_oportunidad DECIMAL(5,2) NULL,
  calificacion_final DECIMAL(5,2) NULL,
  fecha_captura DATE NULL,
  capturada TINYINT(1) NOT NULL DEFAULT 0,
  Fk_numero_control INT(11) NOT NULL,
  Fk_clave_grupo INT(11) NOT NULL,
  PRIMARY KEY (id_calificacion_final),
  KEY idx_ins_al (Fk_numero_control),
  KEY idx_ins_gr (Fk_clave_grupo),
  CONSTRAINT fk_ins_alumno FOREIGN KEY (Fk_numero_control) REFERENCES ALUMNOS(numero_control) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_ins_grupo FOREIGN KEY (Fk_clave_grupo) REFERENCES GRUPOS(clave_grupo) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE KARDEX (
  ingreso INT(11) NOT NULL AUTO_INCREMENT,
  periodo ENUM('VER','EN-JU','AG-DIC') NOT NULL,
  avance INT(5) NOT NULL DEFAULT 0,
  Fk_clave_materia INT(11) NOT NULL,
  Fk_numero_control INT(11) NOT NULL,
  calificacion_final DECIMAL(5,2) NOT NULL,
  PRIMARY KEY (ingreso),
  KEY idx_kardex_mat (Fk_clave_materia),
  KEY idx_kardex_al (Fk_numero_control),
  CONSTRAINT fk_kardex_materia FOREIGN KEY (Fk_clave_materia) REFERENCES MATERIAS(clave_materia) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_kardex_alumno FOREIGN KEY (Fk_numero_control) REFERENCES ALUMNOS(numero_control) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE HORARIOS (
  id_horario INT(11) NOT NULL AUTO_INCREMENT,
  dia_semana ENUM('L,Mr,V','M,J,V','L,Mr','M,J','S') NOT NULL,
  hora_inicio TIME NOT NULL,
  hora_fin TIME NOT NULL,
  salon VARCHAR(20) NOT NULL,
  Fk_no_edificio INT(11) NULL,
  PRIMARY KEY (id_horario),
  KEY idx_horarios_aula (Fk_no_edificio),
  CONSTRAINT fk_horarios_aula FOREIGN KEY (Fk_no_edificio) REFERENCES AULAS(no_aula) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE HOR_MA (
  id_horario_materia INT(11) NOT NULL AUTO_INCREMENT,
  Fk_clave_materia INT(11) NOT NULL,
  Fk_id_horario INT(11) NOT NULL,
  Fk_aulas INT(11) NULL,
  FK_horarios INT(11) NULL,
  Fk_clave_grupo INT(11) NULL,
  PRIMARY KEY (id_horario_materia),
  KEY idx_horma_mat (Fk_clave_materia),
  KEY idx_horma_hor (Fk_id_horario),
  KEY idx_horma_aula (Fk_aulas),
  KEY idx_horma_grupo (Fk_clave_grupo),
  CONSTRAINT fk_horma_materia FOREIGN KEY (Fk_clave_materia) REFERENCES MATERIAS(clave_materia) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_horma_horario FOREIGN KEY (Fk_id_horario) REFERENCES HORARIOS(id_horario) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_horma_aula FOREIGN KEY (Fk_aulas) REFERENCES AULAS(no_aula) ON UPDATE CASCADE ON DELETE SET NULL,
  CONSTRAINT fk_horma_grupo FOREIGN KEY (Fk_clave_grupo) REFERENCES GRUPOS(clave_grupo) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE USUARIOS (
  id_usuario INT(11) NOT NULL AUTO_INCREMENT,
  usuario VARCHAR(50) NOT NULL,
  contrasena_hash VARCHAR(255) NOT NULL,
  rol ENUM('Admin','Docente','Alumno') NOT NULL,
  Fk_numero_control INT(11) NULL,
  Fk_matricula_trabajador INT(11) NULL,
  activo TINYINT(1) NOT NULL DEFAULT 1,
  fecha_creacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_usuario),
  UNIQUE KEY uq_usuarios_usuario (usuario),
  KEY idx_usuarios_alumno (Fk_numero_control),
  KEY idx_usuarios_docente (Fk_matricula_trabajador),
  CONSTRAINT fk_usuarios_alumno FOREIGN KEY (Fk_numero_control) REFERENCES ALUMNOS(numero_control) ON UPDATE CASCADE ON DELETE SET NULL,
  CONSTRAINT fk_usuarios_docente FOREIGN KEY (Fk_matricula_trabajador) REFERENCES DOCENTES(matricula_trabajador) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ===== Restauración de datos =====
INSERT INTO AREAS (id_area_rol,nombre_area,poblacion) SELECT id_area_rol,nombre_area,poblacion FROM _bak_areas;
INSERT INTO CARRERAS (clave_carrera,nombre_carrera,plan_estudios,total_creditos) SELECT clave_carrera,nombre_carrera,plan_estudios,total_creditos FROM _bak_carreras;
INSERT INTO MATERIAS (clave_materia,nombre_materia,creditos,horas_teoricas,horas_practicas,semestre_recomendado,tipo_materia,clave_materia_recur)
SELECT clave_materia,nombre_materia,creditos,horas_teoricas,horas_practicas,semestre_recomendado,tipo_materia,clave_materia_recur FROM _bak_materias;
INSERT INTO DOCENTES (matricula_trabajador,nombre,snombre,apellido_paterno,apellido_materno,genero,fecha_nacimiento)
SELECT matricula_trabajador,nombre,snombre,apellido_paterno,apellido_materno,genero,fecha_nacimiento FROM _bak_docentes;
INSERT INTO ALUMNOS (numero_control,nombre,snombre,apellido_paterno,apellido_materno,anio_ingreso,fecha_nacimiento,genero,semestre_actual,creditos_acumulados,estatus,fk_clave_carrera)
SELECT numero_control,nombre,snombre,apellido_paterno,apellido_materno,anio_ingreso,fecha_nacimiento,genero,semestre_actual,creditos_acumulados,estatus,fk_clave_carrera FROM _bak_alumnos;

INSERT INTO DATOS_PERSONALES_ALUMNOS (Uk_correo_institucional,Uk_telefono,calle,colonia,no_exterior,no_interior,codigo_postal,municipio,estado,Uk_Fk_numero_control)
SELECT correo_institucional, LEFT(telefono,30), LEFT(calle,30), LEFT(colonia,30), COALESCE(no_exterior,'S/N'), no_interior, LEFT(codigo_postal,10), LEFT(municipio,30), LEFT(estado,30), numero_control
FROM _bak_dpa;

INSERT INTO DATOS_PERSONALES_DOCENTES (Uk_correo_institucional,Uk_telefono,calle,colonia,no_exterior,no_interior,codigo_postal,municipio,estado,Uk_Fk_matricula_trabajador)
SELECT correo_institucional, LEFT(telefono,30), LEFT(calle,30), LEFT(colonia,30), COALESCE(no_exterior,'S/N'), no_interior, LEFT(codigo_postal,10), LEFT(municipio,30), LEFT(estado,30), matricula_trabajador
FROM _bak_dpd;

INSERT INTO AULAS (no_aula,nombre_aula,tipo,capacidad)
SELECT no_edificio, nombre_edificio,
  CASE WHEN salon='SI' THEN 'salon' WHEN laboratorio='SI' THEN 'laboratorio' WHEN auditorio='SI' THEN 'auditorio' ELSE 'salon' END,
  capacidad
FROM _bak_edificios;

INSERT INTO HISTORIAL_DOCENTES (id_historial,tipo,fecha_inicio,fecha_fin,estatus,Fk_id_rol,Fk_matricula_trabajador)
SELECT id_historial,
  CASE WHEN administrativo='SI' AND docente='NO' THEN 'Admin' ELSE 'Docente' END,
  fecha_inicio, fecha_fin, estatus, id_rol, matricula_trabajador
FROM _bak_hist_doc;

INSERT INTO RETICULAS (clave_reticula,plan_estudios,semestre,creditos,cadena_materia)
SELECT clave_reticula,plan_estudios,semestre,creditos,cadena_materia FROM _bak_reticulas;

INSERT INTO RET_MA (Fk_clave_materia,Fk_clave_reticula)
SELECT clave_materia, clave_reticula FROM _bak_reticulas;

INSERT INTO GRUPOS (clave_grupo,cupo,Fk_clave_materia,Fk_matricula_trabajador)
SELECT clave_grupo,cupo,clave_materia,matricula_trabajador FROM _bak_grupos;

INSERT INTO INSCRIPCION (id_calificacion_final,calificacion_ordinaria,calificacion_segunda_oportunidad,calificacion_final,fecha_captura,capturada,Fk_numero_control,Fk_clave_grupo)
SELECT id_calificacion_final,calificacion_ordinaria,calificacion_segunda_oportunidad,calificacion_final,fecha_captura,COALESCE(capturada,0),numero_control,clave_grupo
FROM _bak_hist_al;

INSERT INTO KARDEX (ingreso,periodo,avance,Fk_clave_materia,Fk_numero_control,calificacion_final)
SELECT ingreso,periodo,avance,clave_materia,numero_control,calificacion_final FROM _bak_kardex;

INSERT INTO HORARIOS (dia_semana,hora_inicio,hora_fin,salon,Fk_no_edificio)
SELECT
  CASE
    WHEN dias = 'LUN,MIE,VIE' THEN 'L,Mr,V'
    WHEN dias = 'MAR,JUE' THEN 'M,J'
    WHEN dias = 'LUN,MIE' THEN 'L,Mr'
    WHEN dias = 'MAR,JUE,VIE' THEN 'M,J,V'
    WHEN dias = 'SAB' THEN 'S'
    ELSE 'L,Mr,V'
  END,
  hora_inicio,hora_fin,salon,no_edificio
FROM (
  SELECT hora_inicio,hora_fin,salon,no_edificio,
         GROUP_CONCAT(DISTINCT dia_semana ORDER BY FIELD(dia_semana,'LUN','MAR','MIE','JUE','VIE','SAB')) as dias
  FROM _bak_horarios
  GROUP BY hora_inicio,hora_fin,salon,no_edificio
) t;

INSERT INTO HOR_MA (Fk_clave_materia,Fk_id_horario,Fk_aulas,FK_horarios,Fk_clave_grupo)
SELECT DISTINCT bh.clave_materia, h.id_horario, h.Fk_no_edificio, h.id_horario, g.clave_grupo
FROM _bak_horarios bh
JOIN HORARIOS h ON h.hora_inicio=bh.hora_inicio AND h.hora_fin=bh.hora_fin AND h.salon=bh.salon AND (h.Fk_no_edificio<=>bh.no_edificio)
JOIN _bak_grupos g ON g.clave_materia=bh.clave_materia AND g.matricula_trabajador=bh.matricula_trabajador;

INSERT INTO USUARIOS (id_usuario,usuario,contrasena_hash,rol,Fk_numero_control,Fk_matricula_trabajador,activo,fecha_creacion)
SELECT id_usuario,usuario,contrasena_hash,rol,numero_control,matricula_trabajador,COALESCE(activo,1),COALESCE(fecha_creacion,CURRENT_TIMESTAMP)
FROM _bak_usuarios;

SET FOREIGN_KEY_CHECKS = 1;
COMMIT;
