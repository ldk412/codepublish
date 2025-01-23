-- @testpoint: 单独带一个存在的表名查询该表的字段  error
-- @owner: fanfada
drop table if exists USER_ROLES_PRIVS;
create table USER_ROLES_PRIVS
(
    ROLEID     INT primary key, -- 角色ID，假设是整数类型
    ROLENAME   VARCHAR(100),    -- 角色名称，假设是一个长度为100的字符串
    OWNER_ID   INT,             -- 所有者ID，假设是整数类型
    OWNER_NAME VARCHAR(100),    -- 所有者名称，假设是一个长度为100的字符串
    PRIVID     INT              -- 权限ID，假设是整数类型
);

select ROLEID,
       ROLENAME,
       OWNER_ID,
       OWNER_NAME,
       case when sum(case when PRIVID = 28 then 1 else 0 end) = 1 then 'T' else 'F' end as CANCREATEROLE,
       case when sum(case when PRIVID = 30 then 1 else 0 end) = 1 then 'T' else 'F' end as CANCREATESESSION
from USER_ROLES_PRIVS
group by ROLEID, ROLENAME, OWNER_ID, OWNER_NAME;

drop table if exists USER_ROLES_PRIVS;
