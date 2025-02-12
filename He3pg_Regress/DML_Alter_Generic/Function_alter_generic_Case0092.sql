-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 向操作族中添加操作符，成功
ALTER OPERATOR FAMILY alt_opf17 USING btree ADD OPERATOR 1 < (int4, int4);