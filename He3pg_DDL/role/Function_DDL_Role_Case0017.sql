
-- @owner:ruanxiaodong
-- @testpoint: 创建角色，CONNECTION LIMIT选项测试，修改角色r_role_0017的连接数<-1时合理报错

--step1:创建角色，指定连接数;expect:成功
drop role if exists r_role_0017;
create role r_role_0017 with connection limit -1 password 'xiaxia@123';

--step2:查看角色r_role_0017设置连接数的限制;expect:成功
select rolname,rolconnlimit from pg_roles where rolname = 'r_role_0017';

--step3:修改角色r_role_0017的连接数<-1;expect:合理报错
alter role r_role_0017 with connection limit -2;

--step4:清理环境;expect:成功
drop role r_role_0017;