-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 从操作族中删除函数，预期失败（函数不存在）
ALTER OPERATOR FAMILY alt_opf18 USING btree DROP FUNCTION 2 (int4, int4);
-- ERROR:  function 2(integer,integer) does not exist in operator family "alt_opf18"