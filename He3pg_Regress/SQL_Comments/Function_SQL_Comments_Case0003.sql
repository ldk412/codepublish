-- @testpoint: Regress, Function, SQL_Comments, 测试嵌入式和尾随单行注释
-- @owner: sunhuiying 
--step1：测试嵌入式和尾随单行注释；expect：成功
SELECT /* both embedded and trailing single line */ 'both' AS third; -- trailing single line
-- 预期结果：返回一行数据，值为 'both'