-- ExploratoryData Analysis 
SELECT *
FROM layoff_staging2;
 SELECT MAX(total_laid_off),MAX(percentage_laid_off)
 FROM layoff_staging2;
SELECT *
FROM layoff_staging2
WHERE percentage_laid_off =1
ORDER BY total_laid_off  DESC;
SELECT *
FROM layoff_staging2
WHERE percentage_laid_off =1
ORDER BY funds_raised_millions DESC;

SELECT company ,SUM(total_laid_off)
FROM layoff_staging2
GROUP BY company
ORDER BY 2 DESC;
 
 SELECT MIN(`date`),MAX(`date`)
 FROM layoff_staging2;
 
 SELECT industry ,SUM(total_laid_off)
FROM layoff_staging2
GROUP BY industry 
ORDER BY 2 DESC;

SELECT country  ,SUM(total_laid_off)
FROM layoff_staging2
GROUP BY country 
ORDER BY 2 DESC;

SELECT YEAR(`date`) , SUM(total_laid_off)
FROM layoff_staging2
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;

SELECT STAGE ,SUM(total_laid_off)
FROM layoff_staging2
GROUP BY STAGE
ORDER BY 2 DESC;

SELECT substring(`date`,1,7) AS `MONTH`,SUM(total_laid_off)
FROM layoff_staging2
WHERE substring(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`;

WITH Rolling_total AS 
(
SELECT substring(`date`,1,7) AS `MONTH`,SUM(total_laid_off)AS total_off
FROM layoff_staging2
WHERE substring(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
)
SELECT `MONTH`,total_off,SUM(total_off)OVER (ORDER BY `MONTH`)as rolling_total
FROM rolling_total; 

SELECT company, YEAR(`date`),SUM(total_laid_off)
FROM layoff_staging2
GROUP BY company,YEAR(`date`)
ORDER BY 3 DESC;

SELECT company, YEAR(`date`),SUM(total_laid_off)
FROM layoff_staging2
GROUP BY company,YEAR(`date`)
ORDER BY 1 ASC;

WITH Company_year (company,years,total_laid_off) AS 
(
SELECT company, YEAR(`date`),SUM(total_laid_off)
FROM layoff_staging2
GROUP BY company,YEAR(`date`)
)
SELECT *
FROM company_year;

WITH Company_year (company,years,total_laid_off) AS 
(
SELECT company, YEAR(`date`),SUM(total_laid_off)
FROM layoff_staging2
GROUP BY company,YEAR(`date`)
) ,
Company_year_rank AS(
SELECT *,
DENSE_RANK()OVER (PARTITION BY YEARS ORDER BY total_laid_off DESC) AS RANKING 
FROM company_year
WHERE years is not null
)
select*
from company_year_rank
WHERE ranking <=5 ;