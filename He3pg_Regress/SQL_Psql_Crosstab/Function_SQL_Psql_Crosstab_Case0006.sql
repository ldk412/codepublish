-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例6：按年份和月份分组，成功
SELECT EXTRACT(year FROM d) AS year, to_char(d,'Mon') AS """month"" name",
EXTRACT(month FROM d) AS month,
format('sum=%s avg=%s', sum(i), avg(i)::numeric(2,1))
FROM ctv_data
GROUP BY EXTRACT(year FROM d), to_char(d,'Mon'), EXTRACT(month FROM d)
ORDER BY month;
-- 使用 \crosstabview 查看结果
\crosstabview """month"" name" year format year

