
-- @testpoint: 删除表空间后回滚，合理报错
-- @owner: fanfada

--step1：创建表空间;expect：成功
drop role if exists u_abort1;
create ROLE u_abort1 with password 'Bigdata@123';

--he3pg is not support user define tablespace yet,合理报错
create tablespace ts_abort_006 owner u_abort1 location 'tablespace/tablespace_6';

--step2：开始事务;expect：成功
start transaction;

--step3：查看数据;expect：成功
select s.spcname,u.rolname as owner from  pg_tablespace s, pg_roles u where s.spcowner = u.oid and spcname = 'ts_abort_006';

--step4：删除表空间;expect：失败
drop tablespace  ts_abort_006;

--step5：回滚事务;expect：成功
rollback;

--step6：查看数据;expect：成功
select s.spcname,u.rolname as owner from  pg_tablespace s, pg_roles u where s.spcowner = u.oid and spcname = 'ts_abort_006';

--step7：清理环境;expect：成功
drop tablespace  if exists ts_abort_006;
drop role if exists u_abort1;
