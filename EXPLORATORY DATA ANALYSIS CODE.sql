-- To explore data Here I am jsut going to explore the data and find trends or patterns or anything interesting like outliers

-- I'll start with basics by running EASIER QUERIES
SELECT MAX(total_laid_off)
FROM world_layoffs.layoffs_staging2;

-- look at the max percentage laid off to see how big these layoffs were, it shows that almost everyone at that company got laid off
SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM world_layoffs.layoffs_staging2;

-- Which companies had 1 which is basically 100 percent of they company laid off
-- these are mostly startups it looks like who all went out of business during this time
SELECT *
FROM world_layoffs.layoffs_staging2
WHERE  percentage_laid_off = 1;

SELECT *
WHERE  percentage_laid_off IS NOT NULL;

SELECT *
FROM world_layoffs.layoffs_staging2
WHERE  percentage_laid_off = 1
ORDER BY total_laid_off DESC;

-- if I order by funcs_raised_millions I can see how big some of these companies were
-- BritishVolt looks like an EV company, I know that company - wow raised like 2 billion dollars and went under - ouch

SELECT *
FROM world_layoffs.layoffs_staging2
WHERE  percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;

-- Grouping by the company to check the sum of people laid off, I see the tons of workers laid off over time
SELECT company, SUM(total_laid_off)
FROM world_layoffs.layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

-- this it total in the past 3 years or in the dataset
-- looking at when the laying off started and when it ended, looks like it started during the covid period
SELECT MIN(`date`), MAX(`date`) 
FROM world_la yoffs.layoffs_staging2;

-- now I group by industry and check
SELECT industry, SUM(total_laid_off)
FROM world_layoffs.layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;

-- now group by country and check, it show the USA has the highest amount 
SELECT country, SUM(total_laid_off)
FROM world_layoffs.layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;

-- when I group by year I see that 2022 has the highest yet
SELECT YEAR(`date`), SUM(total_laid_off)
FROM world_layoffs.layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;

-- when I group by stage
SELECT stage, SUM(total_laid_off)
FROM world_layoffs.layoffs_staging2
GROUP BY stage
ORDER BY 2 DESC;

-- THESE ARE TOUGHER QUERIES------------------------------------------------------------------------------------------------------------------------------------

-- Earlier I looked at Companies with the most Layoffs. Now I'll look at that per year. It's a little more difficult.
-- I should also look at it`s the progression of layoffs

-- I want to look at the rolling total by month
SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off)
FROM world_layoffs.layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC;

WITH Rolling_Total AS
(
SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off) AS total_off
FROM world_layoffs.layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
)
SELECT `MONTH`, total_off, SUM(total_off) OVER(ORDER BY `MONTH`) AS rolling_total
FROM Rolling_Total;

-- Now I want rank which year they laid off the most people
SELECT company, YEAR(`date`), SUM(total_laid_off) 
FROM world_layoffs.layoffs_staging2
GROUP BY company, YEAR(`date`)
ORDER BY 3 DESC;

WITH Company_Year (company, years, total_laid_off) AS
(
SELECT company, YEAR(`date`), SUM(total_laid_off) 
FROM world_layoffs.layoffs_staging2
GROUP BY company, YEAR(`date`)
), Company_Year_Rank AS
(SELECT *, 
DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS Ranking
FROM Company_Year 
WHERE years IS NOT NULL
)
SELECT *
FROM Company_Year_Rank
WHERE Ranking <= 5
;
-- ranking of these companies according to the no of people laid off in the space of 3 years can be seen
-- in 2020 there is a rank of companies from 1-5 also in 2021, 2022 and 2023








