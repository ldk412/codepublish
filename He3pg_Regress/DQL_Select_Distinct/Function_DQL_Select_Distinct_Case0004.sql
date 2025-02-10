-- @testpoint: Regress, Function, DQL_Select_Distinct
-- @owner: zhangrongzhen 
-- 测试用例4：测试 SELECT DISTINCT 查询，成功
SELECT DISTINCT string4 FROM onek ORDER BY string4;
-- 预期结果：
--  string4 
-- ---------
--  AAAAxx
--  HHHHxx
--  OOOOxx
--  VVVVxx

