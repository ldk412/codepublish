-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 创建操作族，成功
DROP OPERATOR  FAMILY alt_opf1 USING hash;
DROP OPERATOR  FAMILY alt_opf2 USING hash;

CREATE OPERATOR FAMILY alt_opf1 USING hash;
CREATE OPERATOR FAMILY alt_opf2 USING hash;