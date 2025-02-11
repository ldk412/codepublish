-- @testpoint: Regress, Function, Procedure_Fast_Default
-- @owner: huangwei
-- 聚合函数测试，预期成功
SELECT SUM(c_bigint), MAX(c_text COLLATE "C" ), MIN(c_text COLLATE "C") FROM T;