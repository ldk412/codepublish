-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例21：垂直和水平列相同，失败
SELECT v, h, i, c FROM ctv_data;
-- 使用 \crosstabview 查看结果
\crosstabview 2 h 4
-- 预期失败：垂直和水平列必须是不同的列

