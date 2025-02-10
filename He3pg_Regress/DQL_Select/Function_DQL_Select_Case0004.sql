-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例4：测试大于条件的查询，成功
SELECT onek.unique1, onek.stringu1 FROM onek
   WHERE onek.unique1 > 980
   ORDER BY stringu1;
-- 预期结果：返回 unique1 > 980 的所有行，并按 stringu1 升序排序

