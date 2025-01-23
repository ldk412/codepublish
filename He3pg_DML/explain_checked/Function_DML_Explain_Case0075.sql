-- @testpoint: 验证list分区表explain显示的分区索引和创建表时的索引一致
-- @owner: fanfada

--step1:创建list分区表;expect:创建成功
drop table if exists t_dml_explain_0075;
create table t_dml_explain_0075(c1_int int, c2_int int)
partition by list(c1_int);

create table t_dml_explain_0075_p1 partition of t_dml_explain_0075 for values in (100);
create table t_dml_explain_0075_p2 partition of t_dml_explain_0075 for values in (200);
create table t_dml_explain_0075_p3 partition of t_dml_explain_0075 for values in (300);
create table t_dml_explain_0075_p4 partition of t_dml_explain_0075 for values in (400);

--step2:explain显示的分区索引和查询pg_partition系统表;expect:索引一致
explain verbose select * from t_dml_explain_0075 where c1_int = 100;
explain verbose select * from t_dml_explain_0075 partition (p1);
explain verbose select * from t_dml_explain_0075 partition (p2);
explain verbose select * from t_dml_explain_0075 partition (p3);
explain verbose select * from t_dml_explain_0075 partition (p4);

--step3:explain显示的不存在的分区索引;expect:索引为NONE
explain verbose select * from t_dml_explain_0075 where c1_int = 500;

--step4:删除表;expect:删除成功
drop table t_dml_explain_0075;
