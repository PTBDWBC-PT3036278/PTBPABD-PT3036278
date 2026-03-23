/*Aluno: Diego Francischette Blanco - PT3036278*/

/*Questão 1 - Lista dos instrutores e o número de seções que ministraram*/

SELECT instructor.ID, instructor.name, COUNT(teaches.sec_id) AS "Number of sections"
FROM instructor
LEFT OUTER JOIN teaches ON instructor.ID = teaches.ID
GROUP BY instructor.ID, instructor.name;


/*Questão 2 - Consulta da Questão 1 utilizando subconsulta escalar*/

SELECT instructor.ID, instructor.name, 
    (SELECT COUNT(*) 
     FROM teaches
     WHERE teaches.ID = instructor.ID) AS "Number of sections"
FROM instructor;


/*Questão 3 - Lista de seções de curso na primavera de 2010, com nome dos instrutores*/

SELECT s.course_id, s.sec_id, t.ID, s.semester, s.year, 
COALESCE(i.name, '-') AS name
FROM section s
LEFT OUTER JOIN teaches t ON s.course_id = t.course_id 
              AND s.sec_id = t.sec_id 
              AND s.semester = t.semester 
              AND s.year = t.year
LEFT OUTER JOIN instructor i ON t.ID = i.ID
WHERE s.semester = 'Spring' AND s.year = 2010;


/*Questão 4 - Pontos totais por aluno, para todos os seus cursos realizados
 Utilizei CASE para criar a relação entre as notas de conceitos e as notas numéricas*/

SELECT s.ID, s.name, c.title, s.dept_name, t.grade,
    CASE 
        WHEN t.grade = 'A+' THEN 4.0
        WHEN t.grade = 'A'  THEN 3.7
        WHEN t.grade = 'A-' THEN 3.4
        WHEN t.grade = 'B+' THEN 3.1
        WHEN t.grade = 'B'  THEN 2.7
        WHEN t.grade = 'B-' THEN 2.4
        WHEN t.grade = 'C+' THEN 2.1
        WHEN t.grade = 'C'  THEN 1.7
        WHEN t.grade = 'C-' THEN 1.3
        ELSE 0 
    END AS points,
    c.credits,
    (c.credits * (
        CASE 
            WHEN t.grade = 'A+' THEN 4.0
            WHEN t.grade = 'A'  THEN 3.7
            WHEN t.grade = 'A-' THEN 3.4
            WHEN t.grade = 'B+' THEN 3.1
            WHEN t.grade = 'B'  THEN 2.7
            WHEN t.grade = 'B-' THEN 2.4
            WHEN t.grade = 'C+' THEN 2.1
            WHEN t.grade = 'C'  THEN 1.7
            WHEN t.grade = 'C-' THEN 1.3
            ELSE 0 
        END
    )) AS "Pontos totais"
FROM student s
JOIN takes t ON s.ID = t.ID
JOIN course c ON t.course_id = c.course_id;


/*Questão 5 - View a partir da Questão 4*/

CREATE VIEW coeficiente_rendimento AS
SELECT s.ID, s.name, c.title, s.dept_name, t.grade,
    CASE 
        WHEN t.grade = 'A+' THEN 4.0
        WHEN t.grade = 'A'  THEN 3.7
        WHEN t.grade = 'A-' THEN 3.4
        WHEN t.grade = 'B+' THEN 3.1
        WHEN t.grade = 'B'  THEN 2.7
        WHEN t.grade = 'B-' THEN 2.4
        WHEN t.grade = 'C+' THEN 2.1
        WHEN t.grade = 'C'  THEN 1.7
        WHEN t.grade = 'C-' THEN 1.3
        ELSE 0 
    END AS points,
    c.credits,
    (c.credits * (
        CASE 
            WHEN t.grade = 'A+' THEN 4.0
            WHEN t.grade = 'A'  THEN 3.7
            WHEN t.grade = 'A-' THEN 3.4
            WHEN t.grade = 'B+' THEN 3.1
            WHEN t.grade = 'B'  THEN 2.7
            WHEN t.grade = 'B-' THEN 2.4
            WHEN t.grade = 'C+' THEN 2.1
            WHEN t.grade = 'C'  THEN 1.7
            WHEN t.grade = 'C-' THEN 1.3
            ELSE 0 
        END
    )) AS "Pontos totais"
FROM student s
JOIN takes t ON s.ID = t.ID
JOIN course c ON t.course_id = c.course_id;