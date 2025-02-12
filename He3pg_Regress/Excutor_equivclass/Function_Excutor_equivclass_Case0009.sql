-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
create type int8alias1 (
                           input = int8alias1in,
                           output = int8alias1out,
                           like = int8
                       );

CREATE CAST (int8 AS int8alias1) WITHOUT FUNCTION;