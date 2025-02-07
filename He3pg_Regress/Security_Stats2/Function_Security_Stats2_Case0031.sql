-- @testpoint: Regress, Function, Security_Stats2
-- @owner: wuxiaofeng 
-- 用例描述5：测试统计信息在列删除时的行为
-- 承接Case0029
-- 预期结果：成功
CREATE STATISTICS ab1_b_c_stats ON b, c FROM ab1;
CREATE STATISTICS ab1_a_b_c_stats ON a, b, c FROM ab1;
CREATE STATISTICS ab1_b_a_stats ON b, a FROM ab1;
ALTER TABLE ab1 DROP COLUMN a;
\d ab1