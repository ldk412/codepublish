-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 向操作族中添加函数，预期失败（btree比较函数必须有两个参数）
ALTER OPERATOR FAMILY alt_opf14 USING btree ADD FUNCTION 1 fn_opf14(int4);
-- ERROR:  btree comparison functions must have two arguments