-- @owner: opentestcase023
-- @date: 2022/11/1
-- @testpoint: create user if not exists创建用户名长度超过63字符，用户名自动截断

--step1:create user if not exists创建用户名长度超过63字符;expect:用户名自动截断
drop user if exists u_create_user_0003abcdefghigklmnopqrstuvwxyzabcdefghigklmnopqrstuvwxyz;
create user if not exists u_create_user_0003abcdefghigklmnopqrstuvwxyzabcdefghigklmnopqrstuvwxyz password 'Test@123';
select usename from pg_user where usename='u_create_user_0003abcdefghigklmnopqrstuvwxyzabcdefghigklmnopqrstuvwxyz';

--step2:清理环境;expect:成功
drop user if exists u_create_user_0003abcdefghigklmnopqrstuvwxyzabcdefghigklmnopqrstuvwxyz cascade;
drop schema if exists u_create_user_0003abcdefghigklmnopqrstuvwxyzabcdefghigklmnopqrstuvwxyz cascade;