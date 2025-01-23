-- @testpoint: 验证hash-range二级分区表explain显示的分区索引和创建表时的索引一致
-- @owner: fanfada

--step1:创建hash-range二级分区表;expect:创建成功
drop table if exists t_dml_explain_0086;
create table t_dml_explain_0086
(
    c1_date date not null,
    c2_int int not null,
    c3_varchar2 varchar(30)
)
partition by hash(c1_date);

-- 创建主分区 p1，分区依据 c2_date
create table t_dml_explain_0086_p1 partition of t_dml_explain_0086
    for values with (MODULUS 2, REMAINDER 0)
    partition by range (c2_int);

-- 创建 p1 的哈希子分区
CREATE TABLE t_dml_explain_0086_p1_a PARTITION OF t_dml_explain_0086_p1
    FOR VALUES from (MINVALUE ) to (100);

CREATE TABLE t_dml_explain_0086_p1_b PARTITION OF t_dml_explain_0086_p1
    FOR VALUES from (100 ) to (200);

-- 创建主分区 p2，分区依据 c2_date
create table t_dml_explain_0086_p2 partition of t_dml_explain_0086
    for values with (MODULUS 2, REMAINDER 1)
    partition by range (c2_int);

-- 创建 p1 的哈希子分区
CREATE TABLE t_dml_explain_0086_p2_a PARTITION OF t_dml_explain_0086_p2
    FOR VALUES from (MINVALUE ) to (100);

CREATE TABLE t_dml_explain_0086_p2_b PARTITION OF t_dml_explain_0086_p2
    FOR VALUES from (100 ) to (200);


--step2:explain显示的分区索引和查询pg_partition系统表;expect:索引一致
explain (verbose true,costs false) select * from t_dml_explain_0086 where c1_date = '2022-11-02';
explain (verbose true,costs false) select * from t_dml_explain_0086 where c1_date = '2022-11-04';
explain (verbose true,costs false) select * from t_dml_explain_0086 where c2_int = 10;
explain (verbose true,costs false) select * from t_dml_explain_0086 where c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0086 where c1_date = '2022-11-02' and c2_int = 10;
explain (verbose true,costs false) select * from t_dml_explain_0086 where c1_date = '2022-11-02' and c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0086 where c1_date = '2022-11-04' and c2_int = 10;
explain (verbose true,costs false) select * from t_dml_explain_0086 where c1_date = '2022-11-04' and c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0086 partition (p1);
explain (verbose true,costs false) select * from t_dml_explain_0086 partition (p2);
explain (verbose true,costs false) select * from t_dml_explain_0086 subpartition (p1_a);
explain (verbose true,costs false) select * from t_dml_explain_0086 subpartition (p2_a);

--step3:explain显示的不存在的分区索引;expect:索引为NONE
explain (verbose true,costs false) select * from t_dml_explain_0086 where c2_int = 200;

--step4:删除表;expect:删除成功
drop table t_dml_explain_0086;
