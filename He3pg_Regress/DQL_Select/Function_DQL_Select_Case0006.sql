-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例6：测试多条件排序（降序），成功
SELECT onek.unique1, onek.string4 FROM onek
   WHERE onek.unique1 > 980
   ORDER BY string4 DESC, unique1;
-- 预期结果：返回 unique1 > 980 的所有行，并按 string4 降序和 unique1 升序排序

