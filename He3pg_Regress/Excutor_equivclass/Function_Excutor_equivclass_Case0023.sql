-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
CREATE FUNCTION int8alias1cmp(int8, int8alias1) RETURNS int
  STRICT IMMUTABLE LANGUAGE INTERNAL AS 'btint8cmp';