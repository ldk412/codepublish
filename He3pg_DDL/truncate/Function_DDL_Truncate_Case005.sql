
-- @testpoint: truncate 表名 [purge]

--step1:建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_005;
alter system set enable_recyclebin to on;
create table t_ddl_truncate_005 (id int) with (storage_type=ustore);
insert into t_ddl_truncate_005 values(1),(10);

--step2:truncate 表名不加purge expect:成功,查询为空
truncate table t_ddl_truncate_005;
select * from t_ddl_truncate_005;

--step3:闪回表 expect:成功
timecapsule table t_ddl_truncate_005 to before truncate;

--step4:查询表数据 expect:查询为第一次插入数据
select * from t_ddl_truncate_005;

--step5:再次插入数据 expect:成功
insert into t_ddl_truncate_005 values(2),(11);

--step6:truncate 表名加purge expect:成功
truncate table t_ddl_truncate_005 purge;
select * from t_ddl_truncate_005;

--step7:闪回表 expect:成功
timecapsule table t_ddl_truncate_005 to before truncate;

--step8:查询表数据 expect:查询为空
select * from t_ddl_truncate_005;

--step9:清理环境 expect:成功
purge recyclebin;
drop table if exists t_ddl_truncate_005;
alter system set enable_recyclebin to off;
