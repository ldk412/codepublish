--

-- @testpoint: TRUNCATE分区同时更新全局分区索引

--step1:建表 expect:成功
drop table if exists t_partition_inde_0266;
create table t_partition_inde_0266(a int, b int)
partition by range (a)
(
PARTITION p1 values less than (100),
PARTITION p2 values less than (200),
PARTITION p3 values less than (MAXVALUE)
);

--step2:创建索引 expect:成功
drop index if exists i_partition_inde_0266;
create index i_partition_inde_0266 on t_partition_inde_0266 (b) global;

--step3:向表插入数据 expect:成功
insert into t_partition_inde_0266 select a,b from generate_series(0,300,50) t1(a), generate_series(0,300,50) t2(b);

--step4:修改索引 expect:成功
alter table t_partition_inde_0266 truncate partition for (50) update global index;

--step5:查询表数据 expect:成功
set enable_seqscan = off;
set enable_bitmapscan = off;
select * from t_partition_inde_0266 where 0<b and b<100 order by b;

--step6:清理环境 expect:成功
drop table if exists t_partition_inde_0266;