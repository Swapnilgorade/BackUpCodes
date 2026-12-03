SELECT
    fiscal_year,
    School_code,
    division,
    year_grade,
    CASE
        WHEN attributes = 'Period_sept' THEN 'September'
        WHEN attributes = 'period_oct' THEN 'October'
        ELSE attributes
    END AS attributes,
    values
FROM source_table
LATERAL VIEW STACK(
    2,
    'Period_sept', sept_fte,
    'period_oct', period_fte
) AS attributes, values;
