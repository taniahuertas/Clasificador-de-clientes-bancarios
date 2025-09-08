--Consultar data

SELECT *
FROM `Laboratoria_3.loans_outstanding`

--Para contar valores nulos en las columnas de la tabla loans_outstanding

SELECT 
  SUM(case when loan_id is null then 1 else 0 end) as null_loan_id
  ,SUM(case when user_id is null then 1 else 0 end) as null_user_id
  ,SUM(case when loan_type is null then 1 else 0 end) as null_loan_type
  FROM `Laboratoria_3.loans_outstanding`

  --RESULTADO: No hay valores nulos en ninguna columna de la tabla loans_outstanding

  --Identifiación de valores duplicados en la columna loan_id

SELECT 
  loan_id, count (*) as conteo
from `Laboratoria_3.loans_outstanding`
group by loan_id
order by conteo desc

--RESULTADO: No hay valores duplicados en la columna loan_id