USE inscripciones_cursos;

INSERT INTO estudiantes (nombre, edad)
VALUES
('Camila Rojas', 24),
('Diego Soto', 27),
('Valentina Pérez', 22),
('Matías González', 30),
('Fernanda Silva', 26);

SELECT * FROM estudiantes; 

INSERT INTO cursos (nombre, duracion)
VALUES
('Java', 80),
('MySQL', 60),
('HTML y CSS', 40),
('JavaScript', 70);

SELECT * FROM cursos; 

INSERT INTO inscripciones (id_estudiante, id_curso)
VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 4),
(3, 2),
(3, 3),
(4, 3),
(4, 4);

SELECT * FROM inscripciones;

SELECT
    e.id AS estudiante_id,
    e.nombre AS estudiante,
    e.edad,
    c.id AS curso_id,
    c.nombre AS curso,
    c.duracion
FROM estudiantes AS e
LEFT JOIN inscripciones AS i
    ON e.id = i.id_estudiante
LEFT JOIN cursos AS c
    ON i.id_curso = c.id
ORDER BY e.id, c.id;


SELECT
    e.id AS estudiante_id,
    e.nombre AS estudiante,
    e.edad,
    c.nombre AS curso
FROM estudiantes AS e
INNER JOIN inscripciones AS i
    ON e.id = i.id_estudiante
INNER JOIN cursos AS c
    ON i.id_curso = c.id
WHERE c.nombre = 'Java'
ORDER BY e.nombre;

SELECT
    e.id AS estudiante_id,
    e.nombre AS estudiante,
    c.id AS curso_id,
    c.nombre AS curso,
    c.duracion
FROM estudiantes AS e
INNER JOIN inscripciones AS i
    ON e.id = i.id_estudiante
INNER JOIN cursos AS c
    ON i.id_curso = c.id
WHERE e.nombre = 'Camila Rojas'
ORDER BY c.nombre;

SELECT
    c.id AS curso_id,
    c.nombre AS curso,
    COUNT(i.id_estudiante) AS cantidad_estudiantes
FROM cursos AS c
LEFT JOIN inscripciones AS i
    ON c.id = i.id_curso
GROUP BY c.id, c.nombre
ORDER BY c.id;

SELECT
    e.id AS estudiante_id,
    e.nombre AS estudiante,
    e.edad
FROM estudiantes AS e
LEFT JOIN inscripciones AS i
    ON e.id = i.id_estudiante
WHERE i.id_estudiante IS NULL;