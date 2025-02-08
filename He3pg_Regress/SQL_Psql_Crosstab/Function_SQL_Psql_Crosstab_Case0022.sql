-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例22：列数过多，失败
SELECT a, a, 1 FROM generate_series(1,3000) AS a;
-- 使用 \crosstabview 查看结果
\crosstabview
-- 预期失败：列数超出最大限制

