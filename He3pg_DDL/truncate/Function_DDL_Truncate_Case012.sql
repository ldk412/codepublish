
-- @testpoint: alter table truncate 指定分区值清空对应分区

--step1:创建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_012;
create table t_ddl_truncate_012(id int)
partition by range(id)
(
    partition p1 values less than (10),
    partition p2 values less than (20),
    partition p3 values less than (maxvalue)
);
insert into t_ddl_truncate_012 values (generate_series(1,30));

--step2:alter table truncate 指定分区值清空对应分区 expect:成功
alter table t_ddl_truncate_012 truncate partition for (8);
alter table t_ddl_truncate_012 truncate partition for (12);

--step3:查询表数据 expect:只存在p3分区数据
select * from t_ddl_truncate_012;

--step4:清理环境 expect:成功
drop table if exists t_ddl_truncate_012;