-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
CREATE FUNCTION int8alias1in(cstring) RETURNS int8alias1
  STRICT IMMUTABLE LANGUAGE INTERNAL AS 'int8in';