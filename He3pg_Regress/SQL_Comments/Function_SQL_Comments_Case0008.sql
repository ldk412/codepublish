-- @testpoint: Regress, Function, SQL_Comments, 测试注释中包含单引号
-- @owner: sunhuiying 
--step1：测试注释中包含单引号；expect：成功
/* Deeply nested comment.
   This includes a single apostrophe to make sure we aren't decoding this part as a string.
SELECT 'deep nest' AS n1;
*/
-- 预期结果：注释中的SQL语句不会执行，不会返回任何数据

