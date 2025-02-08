-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
ALTER OPERATOR FAMILY integer_ops USING btree ADD
  OPERATOR 3 = (int8alias1, int8alias2);