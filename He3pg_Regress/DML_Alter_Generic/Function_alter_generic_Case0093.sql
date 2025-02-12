-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 向操作族中再次添加操作符，预期失败（操作符已存在）
ALTER OPERATOR FAMILY alt_opf17 USING btree ADD OPERATOR 1 < (int4, int4);
-- ERROR:  operator 1(integer,integer) already exists in operator family "alt_opf17"