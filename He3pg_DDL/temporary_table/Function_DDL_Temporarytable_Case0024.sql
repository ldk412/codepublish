-- @owner: zhangshuai3
-- @testpoint: drop temporary语句删除系统表，合理报错

drop temporary table pg_authid;
drop temporary table pg_class;