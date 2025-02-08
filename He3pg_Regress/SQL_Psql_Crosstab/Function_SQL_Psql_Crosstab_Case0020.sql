-- @testpoint: Regress, Function, SQL_Psql_Crosstab
-- @owner: zhangrongzhen 
-- 测试用例20：列号错误，失败
SELECT v, h, i, c FROM ctv_data;
-- 使用 \crosstabview 查看结果
\crosstabview 2 1 5
-- 预期失败：列号超出范围

