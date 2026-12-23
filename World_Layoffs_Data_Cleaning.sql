SELECT*
 FROM layoffs;
CREATE TABLE Layoff_staging 
like layoffs;

SELECT *
FROM layoff_staging;


 INSERT layoff_staging
 select *
 FROM layoffs;
 
 SELECT *
 from layoff_staging;
 
  select *,
  row_number ()over(PARTITION BY  company ,location , industry,total_laid_off,percentage_laid_off,'date', stage,country,funds_raised_millions)
  as row_num
  from layoff_staging;
 
 with  duplicate_cte as (
 select *,
  row_number ()over(PARTITION BY  company ,location , industry,total_laid_off,percentage_laid_off,'date', stage,country,funds_raised_millions)
  as row_num 
  from layoff_staging)
  select *
from duplicate_cte
  where row_num > 1;
   
   select *
   from  layoff_staging 
   where company  like 'casper';
  -- not updatable 
with  duplicate_cte as (
 select *,
  row_number ()over(PARTITION BY  company ,location , industry,total_laid_off,percentage_laid_off,'date', stage,country,funds_raised_millions)
  as row_num 
  from layoff_staging)
 delete
from duplicate_cte
  where row_num > 1;
 
  
  CREATE TABLE `layoff_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
   `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
  select *
  from layoff_staging2; 

insert  into layoff_staging2
with  duplicate_cte as (
 select *,
  row_number ()over(PARTITION BY  company ,location , industry,total_laid_off,percentage_laid_off,'date', stage,country,funds_raised_millions)
  as row_num 
  from layoff_staging)
  select *
from duplicate_cte;
 -- where row_num > 1;
delete  from  layoff_staging2
where row_num >2;
 select * 
 from  layoff_staging2
 where company like 'ola';
-- working formula 
TRUNCATE TABLE layoff_staging2;
INSERT INTO layoff_staging2
WITH duplicate_cte AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY company, location, industry,
            total_laid_off, percentage_laid_off, `date`,
            stage, country, funds_raised_millions
        ) AS row_num
    FROM layoff_staging
)
SELECT *
FROM duplicate_cte;

delete  from  layoff_staging2
where row_num >1;
 SELECT *
FROM layoff_staging2
WHERE company LIKE 'Ola';

 -- standardizing 
 select *
 from layoff_staging2;
 
  select distinct(trim( company))
  from  layoff_staging2;
  
  UPDATE layoff_staging2
SET company = trim(COMPANY) ;
  
  select distincT(INDUSTRY)
  from  layoff_staging2
  order by 1;
  
  select *
  from layoff_staging2
  where industry like 'crypto%';
  
Update  layoff_staging2
 set  industry ='crypto'
  where industry like 'crypto%';
 
  select distinct country
  from  layoff_staging2
  order  by 1;
  
  select distinct TRIM(TRAILING '.' FROM country )
  from  layoff_staging2
  order  by 1;
  
 UPDATE  layoff_staging2
 SET COUNTRY  = TRIM(TRAILING '.' FROM country )
 WHERE COUNTRY LIKE 'united states%';
 
  select country 
  from layoff_staging2;
  
  select  `date`,
  str_to_date( `date`,'%m/%d/%Y') -- not capital
FROM layoff_staging2;
 
 UPDATE  layoff_staging2
 SET`date`= str_to_date( `date`,'%m/%d/%Y')
 ;
 
 ALTER TABLE layoff_staging2
 MODIFY COLUMN `date` DATE;
 
 SELECT *
 from layoff_staging2
 where total_laid_off IS NULL
 AND percentage_laid_off IS NULL;

SELECT * 
 from layoff_staging2
 where industry is null
 or industry ='';
 
select * 
from layoff_staging2
where company ='airbnb';

SELECT
    company,
    location,
    industry,
    total_laid_off,
    percentage_laid_off,
    `date`,
    stage,
    country,
    funds_raised_millions,
    COUNT(*) AS duplicate_count
FROM layoff_staging2
GROUP BY
    company,
    location,
    industry,
    total_laid_off,
    percentage_laid_off,
    `date`,
    stage,
    country,
    funds_raised_millions
HAVING COUNT(*) > 1;

TRUNCATE TABLE layoff_staging2;

INSERT INTO layoff_staging2
WITH duplicate_cte AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY company, location, industry,
            total_laid_off, percentage_laid_off, `date`,
            stage, country, funds_raised_millions
        ) AS row_num
    FROM layoff_staging
)
SELECT *
FROM duplicate_cte;

DELETE FROM layoff_staging2
WHERE row_num > 1;

SELECT COUNT(*)
FROM layoff_staging2
WHERE row_num > 1;

CREATE TEMPORARY TABLE clean_data AS
SELECT *,
    ROW_NUMBER() OVER (
        PARTITION BY company, location, industry,
        total_laid_off, percentage_laid_off, `date`,
        stage, country, funds_raised_millions
    ) AS new_row_num
FROM layoff_staging2;
TRUNCATE TABLE layoff_staging2;
INSERT INTO layoff_staging2 (
    company, location, industry,
    total_laid_off, percentage_laid_off,
    `date`, stage, country, funds_raised_millions, row_num
)
SELECT
    company, location, industry,
    total_laid_off, percentage_laid_off,
    `date`, stage, country, funds_raised_millions, 1
FROM clean_data
WHERE new_row_num = 1;
DROP TEMPORARY TABLE clean_data;
SELECT *
FROM layoff_staging2
WHERE company = 'Airbnb';
