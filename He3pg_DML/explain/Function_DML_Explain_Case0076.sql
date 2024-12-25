

-- @testpoint: 验证范围分区表explain显示的分区索引和创建表时的索引一致


--step1:创建范围分区表;expect:创建成功
drop table if exists t_dml_explain_0076;
create table t_dml_explain_0076(c1_int int, c2_int int)
partition by range(c1_int)
(
 partition p1 values less than(100),
 partition p2 values less than(200),
 partition p3 values less than(300),
 partition p4 values less than(maxvalue)
 );

--step2:explain显示的分区索引和查询pg_partition系统表;expect:索引一致
explain verbose select * from t_dml_explain_0076 where c1_int = 99;
explain verbose select * from t_dml_explain_0076 where c1_int = 100;
explain verbose select * from t_dml_explain_0076 where c1_int = 200;
explain verbose select * from t_dml_explain_0076 where c1_int = 300;
explain verbose select * from t_dml_explain_0076 where c1_int = 301;
select relname, boundaries from pg_partition order by relname;
explain verbose select * from t_dml_explain_0076 partition (p1);
explain verbose select * from t_dml_explain_0076 partition (p2);
explain verbose select * from t_dml_explain_0076 partition (p3);
explain verbose select * from t_dml_explain_0076 partition (p4);

--step3:删除表;expect:删除成功
drop table t_dml_explain_0076;