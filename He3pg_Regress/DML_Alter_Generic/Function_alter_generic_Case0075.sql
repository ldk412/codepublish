-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 删除操作族，预期成功
DROP OPERATOR FAMILY IF EXISTS alt_opf1 USING hash;
-- 回滚事务，成功
ROLLBACK;