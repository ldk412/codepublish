-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例19：不需要引用列名，失败
SELECT 1 AS "22", 2 AS b, 3 AS "Foo";
-- 使用 \crosstabview 查看结果
\crosstabview 1 "B" "Foo"
-- 预期失败：列名未找到

