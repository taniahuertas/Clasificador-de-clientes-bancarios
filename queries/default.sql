--Consultar data

SELECT *
FROM `Laboratoria_3.default`

--Para contar valores nulos en las columnas user_id y default_flag

SELECT 
  SUM(case when user_id is null then 1 else 0 end) as null_user_id
  ,SUM(case when default_flag is null then 1 else 0 end) as null_default_flag

FROM `proyecto-3-laboratoria-471419.Laboratoria_3.default`

-- RESULTADO: No hay valores nulos en las columnas user_id y default_flag

--Identifiación de valores duplicados en la columna user_id

SELECT 
  user_id, count (*) as conteo
from `Laboratoria_3.default`
group by user_id
order by conteo desc

--RESULTADO: No hay valores duplicados en la columna user_id

-- Conteo de los morosos y no morosos

SELECT 
  default_flag
  ,count (*)
FROM `proyecto-3-laboratoria-471419.Laboratoria_3.default` group by default_flag

-- RESULTADO: Hay 683 morosos y 35317 no morosos
