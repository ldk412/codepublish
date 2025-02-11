-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 测试 ALTER OPERATOR FAMILY ... ADD/DROP，预期失败
CREATE OPERATOR FAMILY alt_opf9 USING gist;
ALTER OPERATOR FAMILY alt_opf9 USING gist ADD OPERATOR 1 < (int4, int4) FOR ORDER BY float_ops;
DROP OPERATOR FAMILY alt_opf9 USING gist;
CREATE OPERATOR FAMILY alt_opf10 USING btree;
ALTER OPERATOR FAMILY alt_opf10 USING btree ADD OPERATOR 1 < (int4, int4) FOR ORDER BY float_ops;
-- 预期失败：btree不支持排序操作符
-- ERROR:  access method "btree" does not support ordering operators
DROP OPERATOR FAMILY alt_opf10 USING btree;