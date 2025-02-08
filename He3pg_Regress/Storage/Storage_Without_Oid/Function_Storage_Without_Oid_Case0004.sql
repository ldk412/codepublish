-- @testpoint: Regress, Function, Storage_Without_Oid
-- @owner: huangwei
-- 尝试在表中查询 OID，预期失败
SELECT count(oid) FROM wo;