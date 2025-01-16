
-- @testpoint: alter table truncate清空分区表,表名不加schema

--step1:创建表并插入数据 expect:成功
drop table if exists t_ddl_truncate_009;
create table t_ddl_truncate_009(id int)
partition by list(id)
(
    partition p1 values (1),
    partition p2 values (2)
);
insert into t_ddl_truncate_009 values (1),(2);

--step2:alter table truncate清空分区表,表名不加schema expect:成功,查询p1分区数据不存在
alter table t_ddl_truncate_009 truncate partition p1;
select * from t_ddl_truncate_009;

--step3:清理环境 expect:成功
drop table if exists t_ddl_truncate_009;