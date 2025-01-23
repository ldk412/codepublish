-- @testpoint: 验证间隔分区表explain显示的分区索引和创建表时的索引一致
-- @owner: fanfada

--step1:创建间隔分区表;expect:创建成功
drop table if exists t_dml_explain_0078;
CREATE TABLE t_dml_explain_0078 (
    c1_int INT,
    c2_date DATE
)
PARTITION BY RANGE (c2_date);

-- 创建每个分区
CREATE TABLE t_dml_explain_0078_p1 PARTITION OF t_dml_explain_0078
    FOR VALUES FROM ('1970-01-01') TO ('2022-11-27');

CREATE TABLE t_dml_explain_0078_p2 PARTITION OF t_dml_explain_0078
    FOR VALUES FROM ('2022-11-27') TO ('2022-11-28');

CREATE TABLE t_dml_explain_0078_p3 PARTITION OF t_dml_explain_0078
    FOR VALUES FROM ('2022-11-28') TO ('2022-11-29');


--step2:explain显示的分区索引和查询pg_partition系统表;expect:索引一致
explain verbose select * from t_dml_explain_0078 where c2_date = '2022-11-26';
explain verbose select * from t_dml_explain_0078 where c2_date = '2022-11-27';
explain verbose select * from t_dml_explain_0078 where c2_date = '2022-11-28';

--step3:explain显示的不存在的分区索引;expect:索引为NONE
explain verbose select * from t_dml_explain_0078 where c2_date = '2022-11-29';

--step4:插入日期范围大于p3分区的数据;expect:插入数据成功，生成新的分区
insert into t_dml_explain_0078 values(1, '2022-11-30');
explain verbose select * from t_dml_explain_0078 where c2_date = '2022-11-30';

--step5:删除表;expect:删除成功
drop table t_dml_explain_0078;
