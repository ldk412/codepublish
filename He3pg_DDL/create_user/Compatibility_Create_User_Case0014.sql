-- @owner: opentestcase023
-- @date: 2022/11/1
-- @testpoint: create user if not exists创建用户指定不符合默认密码规范密码，合理报错

--step1:create user if not exists创建用户指定不符合默认密码规范密码;expect合理报错
drop user if exists u_create_user_0014;
create user if not exists u_create_user_0014 createdb password '12346678';
create user if not exists u_create_user_0014 createdb password 'Test@1';
create user if not exists u_create_user_0014 createdb password 'Teserdsfg';
select usename from pg_user where usename='u_create_user_0014';
