-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例13：测试复杂的 VALUES 查询，成功
SELECT * FROM onek
    WHERE (unique1, ten) IN (VALUES (1, 1), (20, 0), (99, 9), (17, 99))
    ORDER BY unique1;
-- 预期结果：返回匹配的行，并按 unique1 排序

