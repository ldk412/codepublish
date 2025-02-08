-- @testpoint: Regress, Function, Storage_Indirect_Toast
-- @owner: huangwei
-- 验证数据未被破坏，预期成功
SELECT substring(indtoasttest::text, 1, 200) FROM indtoasttest;