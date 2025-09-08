--Consultar data

SELECT *
FROM `Laboratoria_3.user_info`

--Para contar valores nulos en todas las columnas de la tabla user_info

SELECT 
  SUM(case when user_id is null then 1 else 0 end) as null_user_id
  ,SUM(case when age is null then 1 else 0 end) as null_age
  ,SUM(case when sex is null then 1 else 0 end) as sex_age
  ,SUM(case when last_month_salary is null then 1 else 0 end) as null_last_month_salary
  ,SUM(case when number_dependents is null then 1 else 0 end ) as null_number_dependents
  FROM `Laboratoria_3.user_info`

  --RESULTADO: Hay 7199 valores nulos en la columna last_month_salary y 943 en la columna number_dependents

  --Creación de tablas temporales para imputar valores nulos de la comlumna last_month_salary y number_dependents con la mediana

  WITH mediana_salary as (
  SELECT distinct 
  percentile_cont(last_month_salary, 0.5) OVER() as mediana_last_month_salary,
  FROM `Laboratoria_3.user_info` where last_month_salary is not null)

  ,mediana_dependientes as (
    SELECT DISTINCT
    percentile_cont(number_dependents, 0.5) OVER() as mediana_number_dependents,
  FROM `Laboratoria_3.user_info` where number_dependents is not null)

SELECT * FROM mediana_salary
--SELECT * FROM mediana_dependientes

--RESULTADO: La mediana de la columna last_month_salary es 5400.0 y la mediana de la columna number_dependents es 0.0

--Imputación de valores nulos con la mediana y creación de tabla temporal user_info_clean

  WITH mediana_salary as (
  SELECT distinct 
  percentile_cont(last_month_salary, 0.5) OVER() as mediana_last_month_salary,
  FROM `Laboratoria_3.user_info` where last_month_salary is not null)

  ,mediana_dependientes as (
    SELECT DISTINCT
    percentile_cont(number_dependents, 0.5) OVER() as mediana_number_dependents,
  FROM `Laboratoria_3.user_info` where number_dependents is not null)

, user_info_clean as (SELECT 
  user_id, age, sex
  , COALESCE (last_month_salary,(select mediana_last_month_salary from mediana_salary)) as last_month_salary
  , COALESCE(number_dependents, (select mediana_number_dependents from mediana_dependientes)) as number_dependents
  
 FROM `Laboratoria_3.user_info`)
SELECT * FROM user_info_clean
