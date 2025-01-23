
-- @owner:ruanxiaodong
-- @testpoint: 角色名测试，创建新的角色时角色名不符合标识符，合理报错

--step1:角色名符合标识符;expect:成功
drop role if exists test_role1;
create role test_role1 password 'Test@123';
select rolname from pg_authid where rolname = 'Test_role1';
--step2:角色名不符合标识符;expect:合理报错
create role $#test_role1 password 'Test@123';
--step3:清理环境;expect:成功
drop role if exists test_role1;
