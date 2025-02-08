-- @testpoint: Regress, Function, Storage_Indirect_Toast
-- @owner: huangwei
-- 更新计数器而不改变变长字段（触发器生效），预期成功
UPDATE indtoasttest SET cnt = cnt + 1 RETURNING substring(indtoasttest::text, 1, 200);