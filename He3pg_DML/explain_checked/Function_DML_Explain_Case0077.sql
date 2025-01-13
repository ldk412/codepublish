

-- @testpoint: 验证哈希分区表explain显示的分区索引和创建表时的索引一致


--step1:创建哈希分区表;expect:创建成功
drop table if exists t_dml_explain_0077;
create table t_dml_explain_0077(c1_int int, c2_int int)
partition by hash(c1_int)
(
 partition p1,
 partition p2,
 partition p3
 );

--step2:explain显示的分区索引和查询pg_partition系统表;expect:索引一致
explain verbose select * from t_dml_explain_0077 where c1_int = 1;
explain verbose select * from t_dml_explain_0077 where c1_int = 2;
explain verbose select * from t_dml_explain_0077 where c1_int = 3;
select relname, boundaries from pg_partition order by relname;
explain verbose select * from t_dml_explain_0077 partition (p1);
explain verbose select * from t_dml_explain_0077 partition (p2);
explain verbose select * from t_dml_explain_0077 partition (p3);

--step3:删除表;expect:删除成功
drop table t_dml_explain_0077;