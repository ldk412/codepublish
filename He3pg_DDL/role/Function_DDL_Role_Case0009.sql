

-- @testpoint: 角色名长度测试。创建角色名等于63字节的角色，再创建名字的前63位和之前的角色名相同的角色，合理报错角色名已经存在

--step1:创建角色，角色名等于63字节;expect:成功
drop role if exists r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa;
create role r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa identified by 'Test@123';
--step2:创建角色，角色名等于64字节;expect:截断前63位，角色名已存在，报错
create role r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaab identified by 'Test@123';
drop role if exists r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaab;
create role r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaab identified by 'Test@123';
--step3:清理环境;expect:成功
drop role r_role_0009aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa;