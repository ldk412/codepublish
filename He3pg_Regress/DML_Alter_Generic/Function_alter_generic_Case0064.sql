-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 测试 ALTER OPERATOR FAMILY ... ADD/DROP，预期失败
BEGIN TRANSACTION;
CREATE ROLE regress_alter_generic_user6;
CREATE SCHEMA alt_nsp6;
REVOKE ALL ON SCHEMA alt_nsp6 FROM regress_alter_generic_user6;
CREATE OPERATOR FAMILY alt_nsp6.alt_opf6 USING btree;
SET ROLE regress_alter_generic_user6;
ALTER OPERATOR FAMILY alt_nsp6.alt_opf6 USING btree ADD OPERATOR 1 < (int4, int2);
-- 预期失败：没有权限访问模式
-- ERROR:  permission denied for schema alt_nsp6
ROLLBACK;