-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 测试 ALTER OPERATOR FAMILY ... ADD/DROP，预期失败
BEGIN TRANSACTION;
CREATE OPERATOR FAMILY alt_opf12 USING btree;
CREATE FUNCTION fn_opf12  (int4, int2) RETURNS BIGINT AS 'SELECT NULL::BIGINT;' LANGUAGE SQL;
ALTER OPERATOR FAMILY alt_opf12 USING btree ADD FUNCTION 1 fn_opf12(int4, int2);
-- 预期失败：btree比较函数必须返回整数
-- ERROR:  btree comparison functions must return integer
DROP OPERATOR FAMILY alt_opf12 USING btree;
ROLLBACK;