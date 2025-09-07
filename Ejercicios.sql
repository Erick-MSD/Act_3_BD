USE fiesta_db;
 
--  1. ¿Cuatos invitados confirmaron y asistieron?
SELECT p.id_persona, p.nombre, p.apellido, i.metodo_invitacion, c.estado, a.hora_llegada
FROM invitados i
JOIN confirmaciones c ON i.id_persona = c.id_persona
JOIN asistentes a ON i.id_persona = a.id_persona
JOIN personas p ON i.id_persona = p.id_persona
WHERE c.estado = 'Confirma';

-- 2. ¿Quienes fueron invitados (asistieron o no)?
SELECT 
    p.nombre, 
    p.apellido, 
    i.metodo_invitacion, 
    c.estado,
    CASE
        WHEN a.id_persona IS NOT NULL THEN CONCAT('SI - ', a.hora_llegada)
        ELSE 'NO asistió'
    END AS asistencia
FROM personas p
INNER JOIN invitados i ON p.id_persona = i.id_persona
LEFT JOIN confirmaciones c ON p.id_persona = c.id_persona
LEFT JOIN asistentes a ON p.id_persona = a.id_persona
ORDER BY p.nombre;

-- 3. ¿Quienes asistieron a la fiesta?
SELECT
	p.nombre,
    p.apellido,
    a.hora_llegada,
    i.metodo_invitacion
FROM invitados i
RIGHT JOIN asistentes a ON i.id_persona = a.id_persona
INNER JOIN personas p ON a.id_persona = p.id_persona;

-- 4. ¿Quienes estan en invitados o asistentes (o en ambas)
SELECT p.nombre, p.apellido, 'Invitado' as tipo
FROM personas p
INNER JOIN invitados i ON p.id_persona = i.id_persona
UNION
SELECT p.nombre, p.apellido, 'Asistente' as tipo
FROM personas p
INNER JOIN asistentes a ON p.id_persona = a.id_persona
ORDER BY nombre;

-- 5 ¿Como se combinan todas las personas con todos los metodos de invitacion?
SELECT
	p.nombre,
    p.apellido,
    mediodecomunicacion.tipo
FROM personas p
CROSS JOIN (
	SELECT 'WhatsApp' as tipo
    UNION SELECT 'Email'
    UNION SELECT 'Llamada'
    UNION SELECT 'En persona'
) AS mediodecomunicacion;

-- 6. ¿Que invitados no asistieron a la fiesta?
select
	p.nombre,
    p.apellido,
    i.metodo_invitacion
from personas p
inner join invitados i ON  p.id_persona = i.id_persona
left join asistentes a on p.id_persona = a.id_persona
where a.id_persona is null  -- No asistieron
order by p.nombre;

-- 7. ¿Quienes fueron invitados el mismo dia?
SELECT
    i1.id_persona AS persona1_id,
    i2.id_persona AS persona2_id,
    i1.fecha_invitacion AS fecha_compartida
FROM invitados i1
INNER JOIN invitados i2 
    ON i1.fecha_invitacion = i2.fecha_invitacion
   AND i1.id_persona < i2.id_persona
ORDER BY i1.fecha_invitacion;

