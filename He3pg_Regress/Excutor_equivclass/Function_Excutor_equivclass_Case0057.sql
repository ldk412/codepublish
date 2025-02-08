-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang 
-- 预期结果：执行成功
CREATE POLICY p1 ON ec1 USING (f1 < '5'::int8alias1);