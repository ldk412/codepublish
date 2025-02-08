-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例16 ：按引用列名称，成功
SELECT 1 AS "22", 2 AS b, 3 AS "Foo";
-- 使用 \crosstabview 查看结果
\crosstabview "22" B "Foo"

