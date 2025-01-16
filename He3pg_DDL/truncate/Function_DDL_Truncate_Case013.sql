
-- @testpoint: alter table truncate 指定不存在分区值清空分区,合理报错

--step1:创建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_013;
create table t_ddl_truncate_013(id int)
partition by range(id)
(
    partition p1 values less than (10),
    partition p2 values less than (20),
    partition p3 values less than (30)
);
insert into t_ddl_truncate_013 values (generate_series(1,29));

--step2:alter table truncate 指定不存在分区值清空分区 expect:合理报错
alter table  t_ddl_truncate_013 truncate partition for (50);

--step3:清理环境 expect:成功
drop table if exists t_ddl_truncate_013;