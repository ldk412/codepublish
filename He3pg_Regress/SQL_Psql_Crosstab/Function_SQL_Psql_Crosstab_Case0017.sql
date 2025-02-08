-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例17：列名错误，失败
SELECT v, h, c, i FROM ctv_data;
-- 使用 \crosstabview 查看结果
\crosstabview v h j
-- 预期失败：列名未找到

