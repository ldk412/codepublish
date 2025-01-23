-- @owner: linruichao
-- @testpoint: TRUNCATE分区同时更新全局分区索引

--step1:建表 expect:成功
drop table if exists t_partition_inde_0266;
CREATE TABLE t_partition_inde_0266 (
    a INT,
    b INT
) PARTITION BY RANGE (a);

-- 创建分区
CREATE TABLE t_partition_inde_0266_p1 PARTITION OF t_partition_inde_0266
    FOR VALUES FROM (MINVALUE) TO (100);

CREATE TABLE t_partition_inde_0266_p2 PARTITION OF t_partition_inde_0266
    FOR VALUES FROM (100) TO (200);

CREATE TABLE t_partition_inde_0266_p3 PARTITION OF t_partition_inde_0266
    FOR VALUES FROM (200) TO (MAXVALUE);

--step2:创建索引 expect:成功
drop index if exists i_partition_inde_0266;
create index i_partition_inde_0266 on t_partition_inde_0266 (b);

--step3:向表插入数据 expect:成功
insert into t_partition_inde_0266 select a,b from generate_series(0,300,50) t1(a), generate_series(0,300,50) t2(b);

--step5:查询表数据 expect:成功
set enable_seqscan = off;
set enable_bitmapscan = off;
select * from t_partition_inde_0266 where 0<b and b<100 order by b;

--step6:清理环境 expect:成功
drop table if exists t_partition_inde_0266;