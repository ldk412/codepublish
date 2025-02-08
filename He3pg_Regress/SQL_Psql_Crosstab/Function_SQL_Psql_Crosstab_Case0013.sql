-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例13：显示 NULL 值，成功
\pset null '#null#'
SELECT v, h, string_agg(i::text, E'\n') AS i FROM ctv_data
GROUP BY v, h ORDER BY h, v;
-- 使用 \crosstabview 查看结果
\crosstabview v h i

