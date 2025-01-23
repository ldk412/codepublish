
--  @testpoint: 创建用户验证大小写
-- @owner: yuchen

drop table if exists false_3 cascade;
create table false_3 (A int,f int);

--expect:成功
DROP schema if exists TEST_sensitive_52;
DROP USER TEST_sensitive_52;
DROP schema if exists TEST_sensitive_52;
create user TEST_sensitive_52 password '@123456qaz';
--expect:失败
create user test_sensitive_52 password '@123456qaz';
--expect:成功
grant all privileges on false_3 to TeSt_sensitive_52;
--expect:失败
DROP USER TEST_sensitive_52;
DROP USER test_sensitive_52;

drop table if exists false_3 cascade;
