-- @testpoint: Regress, Function, Storage_Indirect_Toast
-- @owner: huangwei
-- 验证主元组和TOAST元组的可见性（最终验证），预期成功
VACUUM FREEZE indtoasttest;
SELECT substring(indtoasttest::text, 1, 200) FROM indtoasttest;