WITH dimensao_tempo AS (

    -- Gera datas de com base na primeira data de pedidos  até 2015
    
    {{ dbt_utils.date_spine(
    datepart="day",
    start_date= "cast('2011-05-31' as date)",
    end_date="cast('2015-01-01' as date)") }}

)

SELECT
{{ dbt_utils.generate_surrogate_key(['date_day']) }} AS sk_tempo,
    CAST(date_day AS DATE) AS data_referencia,
        EXTRACT(DAY FROM date_day) AS dia,
        EXTRACT(MONTH FROM date_day) AS mes,
        EXTRACT(YEAR FROM date_day) AS ano,
        CASE
            WHEN TRIM(TO_CHAR(date_day, 'Day')) = 'Monday' THEN 'Segunda'
            WHEN TRIM(TO_CHAR(date_day, 'Day')) = 'Tuesday' THEN 'Terca'
            WHEN TRIM(TO_CHAR(date_day, 'Day')) = 'Wednesday' THEN 'Quarta'
            WHEN TRIM(TO_CHAR(date_day, 'Day')) = 'Thursday' THEN 'Quinta'
            WHEN TRIM(TO_CHAR(date_day, 'Day')) = 'Friday' THEN 'Sexta'
            WHEN TRIM(TO_CHAR(date_day, 'Day')) = 'Saturday' THEN 'Sabado'
            WHEN TRIM(TO_CHAR(date_day, 'Day')) = 'Sunday' THEN 'Domingo'
        END AS nome_dia,
        CASE
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'January' THEN 'Janeiro'
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'February' THEN 'Fevereiro'
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'March' THEN 'Março'
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'April' THEN 'Abril'
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'May' THEN 'Maio'
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'June' THEN 'Junho'
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'July' THEN 'Julho'
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'August' THEN 'Agosto'
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'September' THEN 'Setembro'
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'October' THEN 'Outubro'
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'November' THEN 'Novembro'
            WHEN TRIM(TO_CHAR(date_day, 'Month')) = 'December' THEN 'Dezembro'
        END AS nome_mes,
        CASE 
            WHEN EXTRACT(MONTH FROM date_day) IN (1,2,3) THEN 1
            WHEN EXTRACT(MONTH FROM date_day) IN (4,5,6) THEN 2
            WHEN EXTRACT(MONTH FROM date_day) IN (7,8,9) THEN 3
            WHEN EXTRACT(MONTH FROM date_day) IN (10,11,12) THEN 4
        END AS trimestre,
        CASE 
            WHEN EXTRACT(DOW FROM date_day) IN (0, 6) THEN TRUE 
            ELSE FALSE 
        END AS eh_fim_de_semana
FROM
    dimensao_tempo