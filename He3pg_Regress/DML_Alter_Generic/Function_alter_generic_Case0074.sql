-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 向操作族中添加函数，预期失败（hash比较函数必须返回INTEGER）
ALTER OPERATOR FAMILY alt_opf1 USING hash ADD FUNCTION 1 fn_opf13(int4);
-- ERROR:  hash function 1 must return integer