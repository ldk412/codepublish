-- @testpoint: Regress, Function, DQL_Select_Distinct_On
-- @owner: zhangrongzhen 
-- 测试用例2：使用 DISTINCT ON 查询，成功
SELECT DISTINCT ON (string4) string4, two, ten
   FROM onek
   ORDER BY string4 using <, two using >, ten using <;
-- 预期结果：
--  string4 | two | ten 
-- ---------+-----+-----
--  AAAAxx  |   1 |   1
--  HHHHxx  |   1 |   1
--  OOOOxx  |   1 |   1
--  VVVVxx  |   1 |   1


