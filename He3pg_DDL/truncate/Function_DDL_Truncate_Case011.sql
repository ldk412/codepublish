
-- @testpoint: alter table truncate 指定跨分区值清空对应分区,合理报错

--step1:创建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_011;
create table t_ddl_truncate_011(id int)
partition by range(id)
(
    partition p1 values less than (10),
    partition p2 values less than (20),
    partition p3 values less than (maxvalue)
);
insert into t_ddl_truncate_011 values (generate_series(1,30));

--step2:alter table truncate 指定跨分区值清空对应分区 expect:合理报错
alter table  t_ddl_truncate_011 truncate partition for (5,21);

--step3:清理环境 expect:成功
drop table if exists t_ddl_truncate_011;