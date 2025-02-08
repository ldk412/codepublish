-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
CREATE FUNCTION int8alias1lt(int8alias1, int8alias1) RETURNS bool
  STRICT IMMUTABLE LANGUAGE INTERNAL AS 'int8lt';

CREATE OPERATOR < (
    PROCEDURE = int8alias1lt,
    LEFTARG = int8alias1, RIGHTARG = int8alias1
);