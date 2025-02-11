-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 测试 ALTER OPERATOR FAMILY ... ADD/DROP，预期失败
CREATE OPERATOR FAMILY alt_opf7 USING btree;
ALTER OPERATOR FAMILY alt_opf7 USING btree ADD OPERATOR 1 < (int4, int2);
ALTER OPERATOR FAMILY alt_opf7 USING btree DROP OPERATOR 1 (int4, int2, int8);
-- 预期失败：DROP OPERATOR时只能指定一个或两个参数类型
-- ERROR:  one or two argument types must be specified
DROP OPERATOR FAMILY alt_opf7 USING btree;