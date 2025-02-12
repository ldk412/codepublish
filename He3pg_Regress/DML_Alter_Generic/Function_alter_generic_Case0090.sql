-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建操作族，成功
DROP OPERATOR FAMILY IF EXISTS alt_opf17 USING btree;
CREATE OPERATOR FAMILY alt_opf17 USING btree;