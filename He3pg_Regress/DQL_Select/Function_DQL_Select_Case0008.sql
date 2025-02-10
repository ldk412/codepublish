-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例8：测试小于条件的查询（降序），成功
SELECT onek.unique1, onek.string4 FROM onek
   WHERE onek.unique1 < 20
   ORDER BY unique1, string4 DESC;
-- 预期结果：返回 unique1 < 20 的所有行，并按 unique1 升序和 string4 降序排序

