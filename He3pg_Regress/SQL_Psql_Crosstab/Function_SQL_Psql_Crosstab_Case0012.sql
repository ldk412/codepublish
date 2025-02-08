-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例12：仅包含 NULL 值，成功
SELECT null, null, null;
-- 使用 \crosstabview 查看结果
\crosstabview

