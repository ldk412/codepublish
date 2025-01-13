-- @owner: opentestcase016
-- @date: 2023/2/1
-- @testpoint: hash分区表基于分区唯一索引进行upsert数据

--step01:创建表 expect:成功
drop table if exists t_dml_upsert_0141;
create table t_dml_upsert_0141 (col1 int, col2 int)
partition by hash(col1)
(
partition p1,
partition p2
);

--step02:在col1列创建唯一索引 expect:成功
create unique index t_unique_key on t_dml_upsert_0141(col1);

--step03::upsert数据,查询表 expect:成功
insert into t_dml_upsert_0141 values(2,2) on duplicate key update nothing;
select * from t_dml_upsert_0141;

--step04:清理环境 expect:成功
drop table t_dml_upsert_0141;
