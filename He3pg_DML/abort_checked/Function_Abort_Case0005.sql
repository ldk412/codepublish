-- @testpoint: 修改表空间后回滚
-- @owner: fanfada

--step1：创建表空间与用户   expect：成功
drop tablespace if exists ts_abort_005_01;
drop tablespace if exists ts_abort_005_02;
drop tablespace if exists ts_abort_005_03;
drop role if exists u_abort1;
drop role if exists u_abort2;
create ROLE u_abort1 with password 'Bigdata@123';
create ROLE u_abort2 with password 'Bigdata@123';

--he3pg is not support user define tablespace yet,合理报错
create tablespace ts_abort_005_01 owner u_abort1 location 'tablespace/tablespace_5';
create TABLESPACE ts_abort_005_02 owner u_abort1 location 'tablespace/tablespace_6';

--step2：开始事务     expect：成功
start transaction;

--step3：查看数据   expect：成功
select s.spcname, u.rolname as owner
from pg_tablespace s,
     pg_roles u
where s.spcowner = u.oid
  and spcname like 'ts_abort%'
order by spcname ASC;

--step4：修改表空间    expect：成功
alter tablespace ts_abort_005_01 rename to ts_abort_005_03;
alter tablespace ts_abort_005_02 owner to u_abort2;
select s.spcname, u.rolname as owner
from pg_tablespace s,
     pg_roles u
where s.spcowner = u.oid
  and spcname like 'ts_abort%'
order by spcname ASC;

--step5：回滚事务   expect：成功
rollback;
SELECT s.spcname, u.rolname as owner
from pg_tablespace s,
     pg_roles u
where s.spcowner = u.oid
  and spcname like 'ts_abort%'
order by spcname ASC;

--step6：清理环境   expect：成功
drop tablespace if exists ts_abort_005_01;
drop tablespace if exists ts_abort_005_02;
drop tablespace if exists ts_abort_005_03;
drop role if exists u_abort1;
drop role if exists u_abort2;
