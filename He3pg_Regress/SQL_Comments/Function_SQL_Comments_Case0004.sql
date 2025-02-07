-- @testpoint: Regress, Function, SQL_Comments, 测试多行注释
-- @owner: sunhuiying 
--step1：测试多行注释；expect：成功
SELECT 'before multi-line' AS fourth;
/* This is an example of SQL which should not execute:
 * select 'multi-line';
 */
SELECT 'after multi-line' AS fifth;
-- 预期结果：返回两行数据，值分别为 'before multi-line' 和 'after multi-line'