-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例23：仅有一列，失败
SELECT 1;
-- 使用 \crosstabview 查看结果
\crosstabview
-- 预期失败：查询必须返回至少三列

