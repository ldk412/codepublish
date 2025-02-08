-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例11：仅包含 NULL 值，失败
SELECT null, null;
-- 使用 \crosstabview 查看结果
\crosstabview
-- 预期失败：查询必须返回至少三列

