-- @testpoint: Regress, Function, alter_generic
-- @owner: ruanxiaodong
-- 再次向操作族中添加操作符和函数，预期失败（操作符已存在）
ALTER OPERATOR FAMILY alt_opf17 USING btree ADD
  OPERATOR 1 < (int4, int2) ,
  OPERATOR 2 <= (int4, int2) ,
  OPERATOR 3 = (int4, int2) ,
  OPERATOR 4 >= (int4, int2) ,
  OPERATOR 5 > (int4, int2) ,
  FUNCTION 1 btint42cmp(int4, int2);
-- ERROR:  operator 1(integer,smallint) already exists in operator family "alt_opf17"