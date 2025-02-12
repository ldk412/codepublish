-- @testpoint: Regress, Function, Excutor_equivclass
-- @owner: jikang
-- 预期结果：执行成功

--setup
drop table if exists tenk1;
drop table if exists ec0;
drop table if exists ec1;
drop table if exists ec2;
drop operator if exists <(int8alias1,int8alias1);
drop function if exists int8alias1cmp;
drop function if exists int8alias1lt;
drop function if exists int8alias1eqint8alias1eq(bigint,int8alias1) CASCADE;
drop function if exists int8alias1eq(int8, int8alias1) CASCADE;
drop function if exists int8alias1eq(int8alias1, int8alias1) CASCADE;
drop function if exists int8alias1eq(int8alias1, int8alias2) CASCADE;
drop function if exists int8alias2eq CASCADE;
drop function if exists int8alias2in CASCADE;
drop function if exists int8alias2out CASCADE;
drop function if exists int8alias1in CASCADE;
drop function if exists int8alias1out CASCADE;
drop type if exists int8alias1;
drop type if exists int8alias2;
drop table if exists tenk1;
create table tenk1 (unique1 int8 primary key, unique2 int8);