-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 从操作族中删除操作符，预期失败（操作符不存在）
ALTER OPERATOR FAMILY alt_opf18 USING btree DROP OPERATOR 1 (int4, int4);
-- ERROR:  operator 1(integer,integer) does not exist in operator family "alt_opf18"