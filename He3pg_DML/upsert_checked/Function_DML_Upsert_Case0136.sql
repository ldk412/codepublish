-- @owner: opentestcase016
-- @date: 2023/2/1
-- @testpoint: range分区表upsert分区键,分区之间修改转移成功

--step01:创建表 expect:成功
drop table if exists t_dml_upsert_0136;
create table t_dml_upsert_0136(a int, b int) partition by range (a)(
partition p1  values less than (10),
partition p2  values less than (maxvalue)
);

--step02:在b列创建唯一索引 expect:成功
create unique index t_unique_key on t_dml_upsert_0136(b);

--step03:插入数据并查询;expect:成功
insert into t_dml_upsert_0136 values(1,1),(2,2),(11,11);
select * from t_dml_upsert_0136 partition(p1);
select * from t_dml_upsert_0136 partition(p2);

--step04:插入数据,冲突时跨分区upsert分区键,按分区查询表数据 expect:分区之间修改转移成功
insert into t_dml_upsert_0136 values(2,2) on duplicate key update a = 15;
select * from t_dml_upsert_0136 partition(p1);
select * from t_dml_upsert_0136 partition(p2);

--step05:清理环境 expect:成功
drop table t_dml_upsert_0136;
