-- @owner: opentestcase016
-- @date: 2023/2/7
-- @testpoint: range分区表基于分区唯一索引进行upsert数据

--step01:创建表 expect:成功
drop table if exists t_dml_upsert_0139;
create table t_dml_upsert_0139(a int, b int) partition by range (a)(
partition p1  values less than (10),
partition p2  values less than (maxvalue)
);

--step02:在a列创建唯一索引 expect:成功
create unique index t_unique_key on t_dml_upsert_0139(a);

--step03:upsert数据,查询表 expect:成功
insert into t_dml_upsert_0139 values(1,1) on duplicate key update nothing;
select * from t_dml_upsert_0139;

--step04:清理环境 expect:成功
drop table t_dml_upsert_0139;
