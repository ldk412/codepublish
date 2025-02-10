-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例2：测试 SELECT DISTINCT 查询，成功
SELECT DISTINCT two FROM onek ORDER BY two;
-- 预期结果：
--  two 
-- -----
--    0
--    1

