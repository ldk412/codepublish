-- @testpoint: 验证range-list二级分区表explain显示的分区索引和创建表时的索引一致
-- @owner: fanfada

--step1:创建range-list二级分区表;expect:创建成功
drop table if exists t_dml_explain_0084;
create table t_dml_explain_0084
(
    c1_date     date not null,
    c2_int      int  not null,
    c3_varchar2 varchar(30)
)
    partition by range (c1_date);

-- 创建分区 p1
create table t_dml_explain_0084_p1 partition of t_dml_explain_0084
    for values from ('1970-01-01') to ( '2022-11-03' )
    partition by list (c2_int);

-- 创建 p1 的子分区
create table t_dml_explain_0084_p1_a partition of t_dml_explain_0084_p1
    for values in (100);

create table  t_dml_explain_0084_p1_b partition of t_dml_explain_0084_p1
    for values in (200);

-- 创建分区 p2
create table t_dml_explain_0084_p2 partition of t_dml_explain_0084
    for values from ('2022-11-03') to ( '2022-11-05' )
    partition by list (c2_int);

-- 创建 p2 的子分区
create table t_dml_explain_0084_p2_a partition of t_dml_explain_0084_p2
    for values in (100);

create table  t_dml_explain_0084_p2_b partition of t_dml_explain_0084_p2
    for values in (200);


--step2:explain显示的分区索引和查询pg_partition系统表;expect:索引一致
explain (verbose true,costs false) select * from t_dml_explain_0084 where c1_date = '2022-11-02';
explain (verbose true,costs false) select * from t_dml_explain_0084 where c1_date = '2022-11-04';
explain (verbose true,costs false) select * from t_dml_explain_0084 where c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0084 where c2_int = 200;
explain (verbose true,costs false) select * from t_dml_explain_0084 where c1_date = '2022-11-02' and c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0084 where c1_date = '2022-11-02' and c2_int = 200;
explain (verbose true,costs false) select * from t_dml_explain_0084 where c1_date = '2022-11-04' and c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0084 where c1_date = '2022-11-04' and c2_int = 200;
explain (verbose true,costs false) select * from t_dml_explain_0084 partition (p1);
explain (verbose true,costs false) select * from t_dml_explain_0084 partition (p2);
explain (verbose true,costs false) select * from t_dml_explain_0084 subpartition (p1_a);
explain (verbose true,costs false) select * from t_dml_explain_0084 subpartition (p2_a);

--step3:explain显示的不存在的分区索引;expect:索引为NONE
explain (verbose true,costs false) select * from t_dml_explain_0084 where c1_date = '2022-11-06';
explain (verbose true,costs false) select * from t_dml_explain_0084 where c2_int = 300;

--step4:删除表;expect:删除成功
drop table t_dml_explain_0084;
