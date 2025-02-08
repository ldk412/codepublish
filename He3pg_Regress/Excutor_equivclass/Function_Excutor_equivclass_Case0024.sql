-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
ALTER OPERATOR FAMILY integer_ops USING btree ADD
  FUNCTION 1 int8alias1cmp (int8, int8alias1);