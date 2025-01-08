
-- @testpoint: 创建角色并设置为会话角色

--step1:创建角色;expect:成功
drop role if exists r_session_0005;
create role r_session_0005 with password 'test@123';

--step2:设置会话角色;expect:成功
alter session set session authorization r_session_0005 password 'test@123';
select session_user, current_user;

--step3:恢复原角色;expect:成功
reset session authorization;

--step4:删除角色;expect:成功
drop role r_session_0005;