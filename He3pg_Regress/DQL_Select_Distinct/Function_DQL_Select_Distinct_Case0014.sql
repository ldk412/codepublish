-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例14：测试 IS DISTINCT FROM 的优化情况，验证常量之间的比较结果，成功
SELECT 2 IS DISTINCT FROM 2 AS "no";
-- 预期结果：
--  no 
-- ----
--  f

