-- @testpoint: 创建表空间后回滚，合理报错
-- @owner: fanfada

--step1：删除表空间；expect：成功
drop tablespace if exists ts_abort_004;

--step2：开始事务；expect：成功
start transaction;

--stp3：查看表数据；expect：成功
select spcname from pg_tablespace where spcname = 'ts_abort_004';

--step4：创建表空间；expect：合理报错
create tablespace ts_abort_004 location 'tablespace/tablespace_1';

--step5：回滚事务；expect：成功
rollback;

--step6：查看表数据；expect：成功
select spcname
from pg_tablespace
where spcname = 'ts_abort_004';

--step7：清理环境；expect：成功
drop tablespace if exists ts_abort_004;
