-- @owner：chenyingrui
-- @testpoint: create user创建用户指定不符合默认密码规范密码，合理报错

--step1:create user创建用户指定不符合默认密码规范密码;expect合理报错
drop user if exists u_create_user_0014;
drop user if exists u_create_user_0015;
drop user if exists u_create_user_0016;

create user u_create_user_0014 with password '1' createdb;
select usename from pg_user where usename='u_create_user_0014';

create user u_create_user_0015 with password '-Test@1' createdb;
select usename from pg_user where usename='u_create_user_0015';

create user u_create_user_0016 with password 'Teserdsfg' createdb;
select usename from pg_user where usename='u_create_user_0016';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0014;
drop user if exists u_create_user_0015;
drop user if exists u_create_user_0016;
drop schema if exists u_create_user_0014 cascade;
drop schema if exists u_create_user_0015 cascade;
drop schema if exists u_create_user_0016 cascade;
