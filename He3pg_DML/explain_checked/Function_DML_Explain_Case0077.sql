-- @testpoint: 验证哈希分区表explain显示的分区索引和创建表时的索引一致
-- @owner: fanfada


--step1:创建哈希分区表;expect:创建成功
drop table if exists t_dml_explain_0077;
CREATE TABLE t_dml_explain_0077 (
                                    c1_int INT,
                                    c2_int INT
)
    PARTITION BY HASH (c1_int);

-- 创建每个分区
CREATE TABLE t_dml_explain_0077_p1 PARTITION OF t_dml_explain_0077
    FOR VALUES WITH (MODULUS 3, REMAINDER 0);

CREATE TABLE t_dml_explain_0077_p2 PARTITION OF t_dml_explain_0077
    FOR VALUES WITH (MODULUS 3, REMAINDER 1);

CREATE TABLE t_dml_explain_0077_p3 PARTITION OF t_dml_explain_0077
    FOR VALUES WITH (MODULUS 3, REMAINDER 2);


--step2:explain显示的分区索引和查询pg_partition系统表;expect:索引一致
explain verbose select * from t_dml_explain_0077 where c1_int = 1;
explain verbose select * from t_dml_explain_0077 where c1_int = 2;
explain verbose select * from t_dml_explain_0077 where c1_int = 3;
explain verbose select * from t_dml_explain_0077 partition (p1);
explain verbose select * from t_dml_explain_0077 partition (p2);
explain verbose select * from t_dml_explain_0077 partition (p3);

--step3:删除表;expect:删除成功
drop table t_dml_explain_0077;
