-- @testpoint: 删除模式,合理报错
-- @owner:ruanxiaodong

drop schema if exists test_case007;

create schema test_case007;

create table test_case007.i_tbl
(
    i int
);

--other objects depend on it 合理报错
drop schema test_case007;
--other objects depend on it 合理报错
drop schema test_case007 restrict;
--cascade模式；expect:成功
drop schema test_case007 cascade;

create schema test_case007;
drop schema test_case007;

create schema test_case007;
drop schema test_case007 restrict;

create schema test_case007;
drop schema test_case007 cascade;

--tearDown
