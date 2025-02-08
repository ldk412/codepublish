-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例7：按垂直和水平分组，成功
SELECT v, h, string_agg(c, E'\n') FROM ctv_data GROUP BY v, h ORDER BY 1, 2;
-- 使用 \crosstabview 查看结果
\crosstabview 1 2 3

