-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 向操作族中添加操作符，预期失败（操作符编号在同一条语句中重复）
ALTER OPERATOR FAMILY alt_opf17 USING btree ADD OPERATOR 1 < (int4, int4), OPERATOR 1 < (int4, int4);
-- ERROR:  operator number 1 for (integer,integer) appears more than once