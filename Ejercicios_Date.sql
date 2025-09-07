USE fiesta_db;

-- Funcion DATE
select
	nombre,
    apellido,
    fecha_invitacion
from personas p
inner join invitados i on p.id_persona = i.id_persona
where date(fecha_invitacion) = '2024-08-15';

-- Funcion TIME
SELECT
    p.nombre,
    p.apellido,
    a.hora_llegada
FROM personas p
INNER JOIN asistentes a ON p.id_persona = a.id_persona
WHERE TIME(a.hora_llegada) < '20:00:00';

-- Funcion YEAR
select
	year(fecha_invitacion) as año,
    count(*) as total_invitaciones
from invitados
group by year(fecha_invitacion);

-- Agregar columna con TIMESTAMP automático
ALTER TABLE personas
ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- Ver el timestamp automático de Miguel
SELECT nombre, apellido, created_at
FROM personas
WHERE nombre = 'Miguel';
