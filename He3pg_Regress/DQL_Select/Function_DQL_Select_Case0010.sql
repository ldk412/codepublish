-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例10：测试排序和过滤，成功
SELECT onek2.unique1, onek2.stringu1 FROM onek2
    WHERE onek2.unique1 < 20
    ORDER BY unique1 DESC;
-- 预期结果：返回 unique1 < 20 的所有行，并按 unique1 降序排序

