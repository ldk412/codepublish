-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例13：测试 IS DISTINCT FROM 的优化情况，验证常量之间的比较结果，成功
SELECT 1 IS DISTINCT FROM 2 AS "yes";
-- 预期结果：
--  yes 
-- -----
--  t

