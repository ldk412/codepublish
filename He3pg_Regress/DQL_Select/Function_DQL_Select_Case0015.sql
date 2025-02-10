-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例15：测试 VALUES 与 UNION ALL，成功
VALUES (1, 2), (3, 4 + 4), (7, 77.7)
UNION ALL
SELECT 2 + 2, 57
UNION ALL
TABLE int8_tbl;
-- 预期结果：返回 VALUES 列表和 UNION ALL 的结果

