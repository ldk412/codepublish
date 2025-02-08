-- @owner chenyingrui
-- @testpoint:创建用户组，CONNECTION LIMIT选项测试-修改为不合理的连接数,合理报错ERROR: invalid connection limit: -2
--创建用户组，指定连接数
drop group if exists test_group9;
create group test_group9 with CONNECTION LIMIT -1 PASSWORD 'Xiaxia@123';
--查看用户test_group9设置连接数的限制
SELECT ROLNAME,ROLCONNLIMIT FROM PG_ROLES WHERE ROLNAME='test_group9';

--修改用户test_group9的连接数<-1,合理报错ERROR: invalid connection limit: -2
alter role test_group9 with CONNECTION LIMIT -2;

--查看用户test_group9设置连接数的限制
SELECT ROLNAME,ROLCONNLIMIT FROM PG_ROLES WHERE ROLNAME='test_group9';

--删除group
drop group test_group9;