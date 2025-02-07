-- @testpoint: Regress, Function, SQL_Comments, 测试嵌入式单行注释
-- @owner: sunhuiying 
--step1：测试嵌入式单行注释；expect：成功
SELECT /* embedded single line */ 'embedded' AS second;
-- 预期结果：返回一行数据，值为 'embedded'