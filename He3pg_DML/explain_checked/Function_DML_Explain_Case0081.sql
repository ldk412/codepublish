-- @testpoint: 验证list-range二级分区表explain显示的分区索引和创建表时的索引一致
-- @owner: fanfada

--step1:创建list-range二级分区表;expect:创建成功
drop table if exists t_dml_explain_0081;
create table t_dml_explain_0081
(
    c1_date date not null,
    c2_int int not null,
    c3_varchar2 varchar(30)
)
partition by list(c1_date);

-- 创建分区 p1
CREATE TABLE t_dml_explain_0081_p1 PARTITION OF t_dml_explain_0081
    FOR VALUES IN ('2022-11-01')
    PARTITION BY range (c2_int);

-- 创建 p1 的子分区
CREATE TABLE t_dml_explain_0081_p1_a PARTITION OF t_dml_explain_0081_p1
    FOR VALUES from  (minvalue ) TO (100);

CREATE TABLE t_dml_explain_0081_p1_B PARTITION OF t_dml_explain_0081_p1
    FOR VALUES from  (100 ) TO (200);

-- 创建分区 p2
CREATE TABLE t_dml_explain_0081_p2 PARTITION OF t_dml_explain_0081
    FOR VALUES IN ('2022-11-02')
    PARTITION BY range (c2_int);

CREATE TABLE t_dml_explain_0081_p2_a PARTITION OF t_dml_explain_0081_p2
    FOR VALUES from  (minvalue ) TO (100);

CREATE TABLE t_dml_explain_0081_p2_B PARTITION OF t_dml_explain_0081_p2
    FOR VALUES from  (100 ) TO (200);


--step2:explain显示的分区索引和查询pg_partition系统表;expect:索引一致
explain (verbose true,costs false) select * from t_dml_explain_0081 where c1_date = '2022-11-01';
explain (verbose true,costs false) select * from t_dml_explain_0081 where c1_date = '2022-11-02';
explain (verbose true,costs false) select * from t_dml_explain_0081 where c2_int = 10;
explain (verbose true,costs false) select * from t_dml_explain_0081 where c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0081 where c1_date = '2022-11-01' and c2_int = 10;
explain (verbose true,costs false) select * from t_dml_explain_0081 where c1_date = '2022-11-01' and c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0081 where c1_date = '2022-11-02' and c2_int = 10;
explain (verbose true,costs false) select * from t_dml_explain_0081 where c1_date = '2022-11-02' and c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0081 partition (p1);
explain (verbose true,costs false) select * from t_dml_explain_0081 partition (p2);
explain (verbose true,costs false) select * from t_dml_explain_0081 subpartition (p1_a);
explain (verbose true,costs false) select * from t_dml_explain_0081 subpartition (p2_a);

--step3:explain显示的不存在的分区索引;expect:索引为NONE
explain (verbose true,costs false) select * from t_dml_explain_0081 where c1_date = '2022-11-03';
explain (verbose true,costs false) select * from t_dml_explain_0081 where c2_int = 200;

--step4:删除表;expect:删除成功
drop table t_dml_explain_0081;
