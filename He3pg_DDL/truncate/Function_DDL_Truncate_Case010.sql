
-- @testpoint: alter table truncate 清空不存在的分区,合理报错

--step1:创建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_010;
create table t_ddl_truncate_010(id int)
partition by list(id)
(
    partition p1 values (1),
    partition p2 values (2)
);
insert into t_ddl_truncate_010 values (1),(2);

--step2:alter table truncate 清空不存在的分区 expect:合理报错
alter table t_ddl_truncate_010 truncate partition p3;

--step3:清理环境 expect:成功
drop table if exists t_ddl_truncate_010;