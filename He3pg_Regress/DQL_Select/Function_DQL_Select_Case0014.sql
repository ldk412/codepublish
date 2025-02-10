-- @testpoint: Regress, Function, DQL_Select
-- @owner: zhangrongzhen 
-- 测试用例14：测试 VALUES 作为独立查询，成功
VALUES (1, 2), (3, 4 + 4), (7, 77.7);
-- 预期结果：返回 VALUES 列表中的值

