-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例10：按窗口函数排序，NULLs 排在最后，成功
SELECT v, h, string_agg(c, E'\n') AS c, row_number() OVER(ORDER BY h NULLS LAST) AS r
FROM ctv_data GROUP BY v, h ORDER BY 1, 3, 2;
-- 使用 \crosstabview 查看结果
\crosstabview v h c r

