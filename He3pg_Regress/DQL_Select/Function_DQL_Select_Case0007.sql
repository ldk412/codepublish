-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例7：测试小于条件的查询，成功
SELECT onek.unique1, onek.string4 FROM onek
   WHERE onek.unique1 < 20
   ORDER BY unique1 DESC, string4;
-- 预期结果：返回 unique1 < 20 的所有行，并按 unique1 降序和 string4 升序排序

