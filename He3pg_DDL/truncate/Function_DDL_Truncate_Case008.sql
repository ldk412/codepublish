-- @testpoint: truncate清空分区表,表名加schema
-- @owner: fanfada

--step1:创建schema expect:成功
drop schema if exists s_ddl_truncate_008 cascade;
create schema s_ddl_truncate_008;

--step2:创建表并插入数据 expect:成功
drop table if exists s_ddl_truncate_008.t_ddl_truncate_008;
create table s_ddl_truncate_008.t_ddl_truncate_008
(
    id INT
) partition by list (id);

-- 创建分区
create table s_ddl_truncate_008.p1 partition of s_ddl_truncate_008.t_ddl_truncate_008 for values in (1);

create table s_ddl_truncate_008.p2 partition of s_ddl_truncate_008.t_ddl_truncate_008 for values in (2);

insert into s_ddl_truncate_008.t_ddl_truncate_008
values (1),
       (2);

--step3:alter table truncate清空分区表,表名加schema expect:成功,查询p2分区数据为空
truncate TABLE s_ddl_truncate_008.p2;

select *
from s_ddl_truncate_008.p2;

--step4:清理环境 expect:成功
drop schema if exists s_ddl_truncate_008 cascade;
