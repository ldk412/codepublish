-- @owner: opentestcase016
-- @date: 2023/2/1
-- @testpoint: list分区表upsert分区键,分区之间修改转移成功

--step01:创建表 expect:成功
drop table if exists t_dml_upsert_0137;
create table t_dml_upsert_0137(col1 int, col2 int)
partition by list(col1)
(
partition p1 values (2000),
partition p2 values (3000),
partition p3 values (4000),
partition p4 values (5000)
);

--step02:在col2列创建唯一索引 expect:成功
create unique index t_unique_key on t_dml_upsert_0137(col2);

--step03:插入数据并查询;expect:成功
insert into t_dml_upsert_0137 values(2000,2000),(3000,3000);
select * from t_dml_upsert_0137 partition(p1);
select * from t_dml_upsert_0137 partition(p2);
select * from t_dml_upsert_0137 partition(p4);

--step04:插入数据,冲突时跨分区upsert分区键,按分区查询表数据 expect:分区之间修改转移成功
insert into t_dml_upsert_0137 values(2000,2000) on duplicate key update col1 = 5000;
select * from t_dml_upsert_0137 partition(p1);
select * from t_dml_upsert_0137 partition(p2);
select * from t_dml_upsert_0137 partition(p4);

--step05:清理环境 expect:成功
drop table t_dml_upsert_0137;
