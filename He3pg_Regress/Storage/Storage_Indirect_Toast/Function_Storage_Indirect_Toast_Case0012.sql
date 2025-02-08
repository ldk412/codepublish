-- @testpoint: Regress, Function, Storage_Indirect_Toast
-- @owner: huangwei
-- 插入新数据并验证，预期成功
INSERT INTO indtoasttest (descr, f1, f2) VALUES ('one-toasted,one-null, via indirect', repeat('1234567890', 30000), NULL);
SELECT substring(indtoasttest::text, 1, 200) FROM indtoasttest;