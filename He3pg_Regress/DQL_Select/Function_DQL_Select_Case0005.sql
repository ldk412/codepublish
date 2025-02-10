-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例5：测试多条件排序，成功
SELECT onek.unique1, onek.string4 FROM onek
   WHERE onek.unique1 > 980
   ORDER BY string4, unique1 DESC;
-- 预期结果：返回 unique1 > 980 的所有行，并按 string4 升序和 unique1 降序排序

