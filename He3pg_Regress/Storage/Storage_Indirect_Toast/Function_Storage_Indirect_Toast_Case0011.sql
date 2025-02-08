-- @testpoint: Regress, Function, Storage_Indirect_Toast
-- @owner: huangwei
-- 更新计数器且修改字段值（触发器生效），预期成功
UPDATE indtoasttest SET cnt = cnt + 1, f1 = '-' || f1 || '-' RETURNING substring(indtoasttest::text, 1, 200);