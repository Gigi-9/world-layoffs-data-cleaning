-- removing null values 
select *
 from layoff_staging2 t1
 join layoff_staging2 t2 
 on t1.company = t2.company 
 where (t1.industry Is NULL OR t1.industry='')
 AND t2.industry IS NOT NULL;
 
ALTER TABLE layoff_staging2
DROP column row_num;
SELECT * 
FROM layoff_staging2;

select t2.industry ,t1.industry 
 from layoff_staging2 t1
 join layoff_staging2 t2 
 on t1.company = t2.company 
 where (t1.industry Is NULL OR t1.industry='')
 AND t2.industry IS NOT NULL;
 
 update layoff_staging2 t1
 JOIN layoff_staging2 t2
 On t1.company =t2.company 
 SET t1.industry =t2.industry 
 where (t1.industry Is NULL OR t1.industry='')
 AND t2.industry IS NOT NULL;
 -- since changes are zero we try a different   way
  UPDATE  layoff_staging2
  set industry= null
  Where industry ='';
  --  change space to null
  update layoff_staging2 t1
 JOIN layoff_staging2 t2
 On t1.company =t2.company 
 SET t1.industry =t2.industry 
 where t1.industry Is NULL 
 AND t2.industry IS NOT NULL;
 -- looking for other null values 
 select * 
 from layoff_staging2;
 -- null values in total laid off and  percentage laid off
  select *
  from layoff_staging2
  WHERE total_laid_off IS NULL 
  AND percentage_laid_off is null;
  -- we can delete  the rows  sinc e its not relevant here
  delete 
  from layoff_staging2
 WHERE total_laid_off IS NULL 
  AND percentage_laid_off is null;
 select *
 from layoff_staging2;