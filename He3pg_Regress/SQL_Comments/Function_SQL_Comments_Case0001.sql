-- @testpoint: Regress, Function, SQL_Comments, 测试单行注释
-- @owner: sunhuiying 
--step1：测试单行注释；expect：成功
SELECT 'trailing' AS first; -- trailing single line
-- 预期结果：返回一行数据，值为 'trailing'