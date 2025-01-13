

-- @testpoint: 验证hash-list二级分区表explain显示的分区索引和创建表时的索引一致

--step1:创建hash-list二级分区表;expect:创建成功
drop table if exists t_dml_explain_0087;
create table t_dml_explain_0087
(
    c1_date date not null,
    c2_int int not null,
    c3_varchar2 varchar2(30)
)
partition by hash(c1_date) subpartition by list(c2_int)
(
  partition p1
  (
    subpartition p1_a values (100),
    subpartition p1_b values (200)
  ),
  partition p2
  (
    subpartition p2_a values (100),
    subpartition p2_b values (200)
  )
);

--step2:explain显示的分区索引和查询pg_partition系统表;expect:索引一致
explain (verbose true,costs false) select * from t_dml_explain_0087 where c1_date = '2022-11-02';
explain (verbose true,costs false) select * from t_dml_explain_0087 where c1_date = '2022-11-04';
explain (verbose true,costs false) select * from t_dml_explain_0087 where c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0087 where c2_int = 200;
explain (verbose true,costs false) select * from t_dml_explain_0087 where c1_date = '2022-11-02' and c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0087 where c1_date = '2022-11-02' and c2_int = 200;
explain (verbose true,costs false) select * from t_dml_explain_0087 where c1_date = '2022-11-04' and c2_int = 100;
explain (verbose true,costs false) select * from t_dml_explain_0087 where c1_date = '2022-11-04' and c2_int = 200;
select relname, boundaries from pg_partition order by relname;;
explain (verbose true,costs false) select * from t_dml_explain_0087 partition (p1);
explain (verbose true,costs false) select * from t_dml_explain_0087 partition (p2);
explain (verbose true,costs false) select * from t_dml_explain_0087 subpartition (p1_a);
explain (verbose true,costs false) select * from t_dml_explain_0087 subpartition (p2_a);

--step3:explain显示的不存在的分区索引;expect:索引为NONE
explain (verbose true,costs false) select * from t_dml_explain_0087 where c2_int = 300;

--step4:删除表;expect:删除成功
drop table t_dml_explain_0087;