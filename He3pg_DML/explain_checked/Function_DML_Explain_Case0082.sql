-- @testpoint: 验证list-hash二级分区表explain显示的分区索引和创建表时的索引一致
-- @owner: fanfada

--step1:创建list-hash二级分区表;expect:创建成功
drop table if exists t_dml_explain_0082;
-- 删除表（如果存在）
DROP TABLE IF EXISTS t_dml_explain_0082;

-- 创建父表并进行分区
CREATE TABLE t_dml_explain_0082
(
    c1_date     DATE NOT NULL,
    c2_int      INT  NOT NULL,
    c3_varchar2 VARCHAR(30)
)
    PARTITION BY LIST (c1_date);

-- 创建主分区 p1，分区依据 c1_date
CREATE TABLE t_dml_explain_0082_p1 PARTITION OF t_dml_explain_0082
    FOR VALUES IN ('2022-11-01')
    PARTITION BY HASH (c2_int);

-- 创建 p1 的哈希子分区
CREATE TABLE t_dml_explain_0082_p1_a PARTITION OF t_dml_explain_0082_p1
    FOR VALUES WITH (MODULUS 2, REMAINDER 0);

CREATE TABLE t_dml_explain_0082_p1_b PARTITION OF t_dml_explain_0082_p1
    FOR VALUES WITH (MODULUS 2, REMAINDER 1);

-- 创建主分区 p2，分区依据 c1_date
CREATE TABLE t_dml_explain_0082_p2 PARTITION OF t_dml_explain_0082
    FOR VALUES IN ('2022-11-02')
    PARTITION BY HASH (c2_int);

-- 创建 p2 的哈希子分区
CREATE TABLE t_dml_explain_0082_p2_a PARTITION OF t_dml_explain_0082_p2
    FOR VALUES WITH (MODULUS 2, REMAINDER 0);

CREATE TABLE t_dml_explain_0082_p2_b PARTITION OF t_dml_explain_0082_p2
    FOR VALUES WITH (MODULUS 2, REMAINDER 1);

--step2:explain显示的分区索引和查询pg_partition系统表;expect:索引一致
explain (verbose true,costs false) select * from t_dml_explain_0082 where c1_date = '2022-11-01';
explain (verbose true,costs false) select * from t_dml_explain_0082 where c1_date = '2022-11-02';
explain (verbose true,costs false) select * from t_dml_explain_0082 where c2_int = 1;
explain (verbose true,costs false) select * from t_dml_explain_0082 where c2_int = 2;
explain (verbose true,costs false) select * from t_dml_explain_0082 where c1_date = '2022-11-01' and c2_int = 1;
explain (verbose true,costs false) select * from t_dml_explain_0082 where c1_date = '2022-11-01' and c2_int = 2;
explain (verbose true,costs false) select * from t_dml_explain_0082 where c1_date = '2022-11-02' and c2_int = 1;
explain (verbose true,costs false) select * from t_dml_explain_0082 where c1_date = '2022-11-02' and c2_int = 2;
explain (verbose true,costs false) select * from t_dml_explain_0082 partition (p1);
explain (verbose true,costs false) select * from t_dml_explain_0082 partition (p2);
explain (verbose true,costs false) select * from t_dml_explain_0082 subpartition (p1_a);
explain (verbose true,costs false) select * from t_dml_explain_0082 subpartition (p2_a);

--step3:explain显示的不存在的分区索引;expect:索引为NONE
explain (verbose true,costs false) select * from t_dml_explain_0082 where c1_date = '2022-11-03';

--step4:删除表;expect:删除成功
drop table t_dml_explain_0082;
