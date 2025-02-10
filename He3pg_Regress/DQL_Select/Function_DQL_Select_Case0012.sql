-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例12：测试 VALUES 列表，成功
SELECT * FROM onek, (VALUES (147, 'RFAAAA'), (931, 'VJAAAA')) AS v (i, j)
    WHERE onek.unique1 = v.i AND onek.stringu1 = v.j;
-- 预期结果：返回匹配的行

