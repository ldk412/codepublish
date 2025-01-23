-- @testpoint: 验证列存分区表explain显示的分区索引和创建表时的索引一致
-- @owner: fanfada

--step1:创建列存分区表;expect:创建成功
drop table if exists t_dml_explain_0079;
create table t_dml_explain_0079(c1_int int, c2_int int)
partition by range(c1_int);

create table t_dml_explain_0079_p1 partition of t_dml_explain_0079 for values from (MINVALUE ) to  (100);
create table t_dml_explain_0079_p2 partition of t_dml_explain_0079 for values from (100 ) to  (200);
create table t_dml_explain_0079_p3 partition of t_dml_explain_0079 for values from (200 ) to  (300);

--step2:explain显示的分区索引和查询pg_partition系统表;expect:索引一致
explain verbose select * from t_dml_explain_0079 where c1_int = 99;
explain verbose select * from t_dml_explain_0079 where c1_int = 100;
explain verbose select * from t_dml_explain_0079 where c1_int = 200;

--step3:explain显示的不存在的分区索引;expect:索引为NONE
explain verbose select * from t_dml_explain_0079 where c1_int = 300;

--step4:删除表;expect:删除成功
drop table t_dml_explain_0079;
