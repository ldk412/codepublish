-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例8：测试 SELECT DISTINCT 查询，成功
SELECT count(*) FROM
  (SELECT DISTINCT two, four, two FROM tenk1) ss;
-- 预期结果：
--  count 
-- -------
--      4

