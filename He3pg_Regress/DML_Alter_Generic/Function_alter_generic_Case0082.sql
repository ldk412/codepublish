-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建操作族，成功
DROP OPERATOR FAMILY IF EXISTS alt_opf15 USING hash;
CREATE OPERATOR FAMILY alt_opf15 USING hash;