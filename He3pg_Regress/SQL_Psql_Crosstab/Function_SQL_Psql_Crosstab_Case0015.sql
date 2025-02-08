-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例15：按列位置和名称混合引用，成功
SELECT v, h, string_agg(i::text, E'\n') AS i, string_agg(c, E'\n') AS c
FROM ctv_data GROUP BY v, h ORDER BY h, v;
-- 使用 \crosstabview 查看结果
\crosstabview 1 "h" 4

