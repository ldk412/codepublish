-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例5：按月份分组，成功
SELECT v, to_char(d, 'Mon') AS "month name", EXTRACT(month FROM d) AS num,
count(*) FROM ctv_data
GROUP BY 1, 2, 3
ORDER BY 1;
-- 使用 \crosstabview 查看结果
\crosstabview v "month name" 4 num

