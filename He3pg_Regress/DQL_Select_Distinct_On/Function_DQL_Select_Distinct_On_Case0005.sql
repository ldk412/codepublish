-- @testpoint: Regress, Function, DQL_Select_Distinct_On
-- @owner: zhangrongzhen 
-- 测试用例5：测试 DISTINCT ON 查询中的 volatile 函数，成功
SELECT DISTINCT ON (1) floor(random()) AS r, f1 FROM int4_tbl ORDER BY 1, 2;
-- 预期结果：
--  r |     f1      
-- ---+-------------
--  0 | -2147483647