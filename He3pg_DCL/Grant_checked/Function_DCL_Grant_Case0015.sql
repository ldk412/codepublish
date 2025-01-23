
-- @owner yuchen

-- @testpoint: 将表空间的访问权限赋予指定的用户或角色，合理报错
-- @modified by: opentestcase001 at 2021/7/15,增加清理环境

drop user if exists user_015;
create user user_015;
drop tablespace if exists tbspc;

--expect:失败
create tablespace tbspc location 'tablespace/tablespace_111';
--expect:失败
grant all on tablespace tbspc to user_015;

--回收权限expect:失败
revoke all privileges on tablespace tbspc from user_015;

--expect:成功
drop tablespace if exists tbspc;
drop user if exists user_015;

