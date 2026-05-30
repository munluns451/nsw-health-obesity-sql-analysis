-- NSW Health Obesity Analysis
-- Munna Naharki | github.com/munluns451
-- Data Source: HealthStats NSW — NSW Ministry of Health

-- Q1: Overall NSW obesity trend 2002-2024
SELECT *
FROM obesity_trend
WHERE "Body mass index" = 'Obese'
ORDER BY Period ASC;
-- Insight: Obesity nearly doubled from 14.7% in 2002 to 26.5% in 2024
-- Consistent increase every year over 22 years

-- Q2: Males vs Females vs NSW overall comparison (JOIN)
SELECT 
    t.Period,
    t."Per cent" AS nsw_overall,
    s."Per cent" AS by_sex,
    s.Sex
FROM obesity_trend t
INNER JOIN obesity_by_sex s 
    ON t.Period = s.Period
    AND t."Body mass index" = s."Body mass index"
WHERE t."Body mass index" = 'Obese'
AND s.Sex != 'Persons'
ORDER BY t.Period ASC;
-- Insight: Gender flip observed -- early 2000s males higher
-- By 2024 females (27%) overtook males (25.9%) for obesity

-- Q3: Sex comparison for overweight or obese 2024
SELECT Sex, "Per cent"
FROM obesity_by_age
WHERE "Body mass index" = 'Overweight or obese'
AND Period = 2024
AND "Age (years)" = 'All ages'
ORDER BY "Per cent" DESC;
-- Insight: Males (67%) significantly higher than Females (55.9%)
-- Males tend to be overweight, females tend to be obese

-- Q4: Rich vs Poor areas obesity comparison 2024
SELECT "Socioeconomic area", "Per cent"
FROM obesity_by_socio
WHERE "Body mass index" = 'Obese'
AND Period = 2024
AND "Socioeconomic area" != 'NSW'
ORDER BY "Per cent" DESC;
-- Insight: Poorest areas (32.5%) have 63% more obesity than richest (19.9%)
-- Clear pattern -- as disadvantage increases, obesity increases

-- Q5: How much has obesity increased since 2002?
SELECT Period, "Per cent"
FROM obesity_trend
WHERE "Body mass index" = 'Obese'
AND Period IN (2002, 2024);
-- Insight: Obesity increased from 14.7% to 26.5% -- 80% increase in 22 years
-- At this rate obesity will exceed 35% by 2035

-- Q6: Which quintile worsened most 2002-2024? (Self JOIN)
SELECT 
    a."Socioeconomic area",
    a."Per cent" AS pct_2002,
    b."Per cent" AS pct_2024,
    ROUND(b."Per cent" - a."Per cent", 1) AS increase
FROM obesity_by_socio a
INNER JOIN obesity_by_socio b 
    ON a."Socioeconomic area" = b."Socioeconomic area"
WHERE a."Body mass index" = 'Obese'
AND b."Body mass index" = 'Obese'
AND a.Period = 2002
AND b.Period = 2024
AND a."Socioeconomic area" != 'NSW'
ORDER BY increase DESC;
-- Insight: Poorest areas increased by 15.1% vs richest only 9.6%
-- Health inequality GAP is WIDENING over time