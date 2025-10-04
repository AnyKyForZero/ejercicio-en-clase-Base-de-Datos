DELIMITER //

-- 1. Procedimiento para inscribir un estudiante en un curso
CREATE PROCEDURE inscribir_estudiante (
    IN p_id_estudiante INT,
    IN p_id_curso INT,
    IN p_fecha DATE
)
BEGIN
    INSERT INTO Inscripciones (id_estudiante, id_curso, fecha_inscripcion)
    VALUES (p_id_estudiante, p_id_curso, p_fecha);
END //

-- 2. Procedimiento para calcular el promedio de notas de un estudiante
CREATE PROCEDURE promedio_notas_estudiante (
    IN p_id_estudiante INT,
    OUT p_promedio DECIMAL(5,2)
)
BEGIN
    SELECT AVG(c.nota)
    INTO p_promedio
    FROM Calificaciones c
    JOIN Inscripciones i ON c.id_inscripcion = i.id_inscripcion
    WHERE i.id_estudiante = p_id_estudiante;
END //

-- 3. Procedimiento para obtener la lista de cursos en los que está inscrito un estudiante
CREATE PROCEDURE cursos_por_estudiante (
    IN p_id_estudiante INT
)
BEGIN
    SELECT cu.nombre, cu.descripcion, i.fecha_inscripcion
    FROM Inscripciones i
    JOIN Cursos cu ON i.id_curso = cu.id_curso
    WHERE i.id_estudiante = p_id_estudiante;
END //

-- 4. Procedimiento para actualizar la calificación de un estudiante en un curso
CREATE PROCEDURE actualizar_calificacion (
    IN p_id_estudiante INT,
    IN p_id_curso INT,
    IN p_nueva_nota DECIMAL(5,2),
    IN p_fecha DATE
)
BEGIN
    DECLARE v_id_inscripcion INT;

    SELECT id_inscripcion INTO v_id_inscripcion
    FROM Inscripciones
    WHERE id_estudiante = p_id_estudiante AND id_curso = p_id_curso;

    UPDATE Calificaciones
    SET nota = p_nueva_nota, fecha_evaluacion = p_fecha
    WHERE id_inscripcion = v_id_inscripcion;
END //

-- 5. Procedimiento para eliminar la inscripción de un estudiante en un curso
CREATE PROCEDURE eliminar_inscripcion (
    IN p_id_estudiante INT,
    IN p_id_curso INT
)
BEGIN
    DECLARE v_id_inscripcion INT;

    SELECT id_inscripcion INTO v_id_inscripcion
    FROM Inscripciones
    WHERE id_estudiante = p_id_estudiante AND id_curso = p_id_curso;

    DELETE FROM Calificaciones WHERE id_inscripcion = v_id_inscripcion;
    DELETE FROM Inscripciones WHERE id_inscripcion = v_id_inscripcion;
END //

DELIMITER ;