-- @owner chenyingrui
-- @testpoint:创建用户组，添加option选项，设置用户组允许流复制或设置系统为备份模式;成功
drop group if exists test_group7;
create group test_group7 with REPLICATION PASSWORD 'Xiaxia@123';
--查询test_group7角色是否为一个复制的角色
select rolname,rolreplication from pg_authid where rolname = 'test_group7';

--删除group
drop group test_group7;
