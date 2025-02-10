-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例3：测试 SELECT DISTINCT 查询，成功
SELECT DISTINCT ten FROM onek ORDER BY ten;
-- 预期结果：
--  ten 
-- -----
--    0
--    1
--    2
--    3
--    4
--    5
--    6
--    7
--    8
--    9

