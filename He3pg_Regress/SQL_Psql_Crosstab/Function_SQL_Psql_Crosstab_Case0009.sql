-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例9：按窗口函数降序排序，成功
SELECT v, h, string_agg(c, E'\n') AS c, row_number() OVER(ORDER BY h DESC) AS r
FROM ctv_data GROUP BY v, h ORDER BY 1, 3, 2;
-- 使用 \crosstabview 查看结果
\crosstabview v h c r

