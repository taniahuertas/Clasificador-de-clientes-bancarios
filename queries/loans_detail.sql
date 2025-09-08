--Consultar data

SELECT *
FROM `Laboratoria_3.loans_detail`

--Para contar valores nulos en todas las columnas de la tabla loans_detail

SELECT 
  SUM(case when user_id is null then 1 else 0 end) as null_user_id
  ,SUM(case when more_90_days_overdue is null then 1 else 0 end) as null_more_90_days_overdue
  ,SUM(case when using_lines_not_secured_personal_assets is null then 1 else 0 end) as null_using_lines_not_secured_personal_assets
  ,SUM(case when number_times_delayed_payment_loan_30_59_days is null then 1 else 0 end) as null_number_times_delayed_payment_loan_30_59_days
  ,SUM(case when debt_ratio is null then 1 else 0 end) as null_debt_ratio
  ,SUM(case when number_times_delayed_payment_loan_60_89_days is null then 1 else 0 end) as null_number_times_delayed_payment_loan_60_89_days

from `Laboratoria_3.loans_detail`

--RESULTADO: No hay valores nulos en ninguna columna de la tabla loans_detail

--Identifiación de valores duplicados en la columna user_id

SELECT 
  user_id, count (*) as conteo
from `Laboratoria_3.loans_detail`
group by user_id
order by conteo desc

--RESULTADO: No hay valores duplicados en la columna user_id