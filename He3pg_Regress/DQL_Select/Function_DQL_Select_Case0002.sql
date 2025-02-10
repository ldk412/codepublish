-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例2：测试 B-tree 索引查询，成功
SELECT * FROM onek
   WHERE onek.unique1 < 10
   ORDER BY onek.unique1;
-- 预期结果：返回 unique1 < 10 的所有行

