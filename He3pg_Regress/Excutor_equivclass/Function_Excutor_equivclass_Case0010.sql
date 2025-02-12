-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
create type int8alias2 (
                           input = int8alias2in,
                           output = int8alias2out,
                           like = int8
                       );
CREATE CAST (int8 AS int8alias2) WITHOUT FUNCTION;