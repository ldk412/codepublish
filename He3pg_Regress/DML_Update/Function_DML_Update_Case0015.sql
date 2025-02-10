-- @testpoint: Regress, Function, DML_Update
-- @owner: huangwei
-- 更新为 TOASTed 值
UPDATE update_test SET c = repeat('x', 10000) WHERE c = 'car';

-- 查询更新后的数据
SELECT a, b, char_length(c) FROM update_test;

