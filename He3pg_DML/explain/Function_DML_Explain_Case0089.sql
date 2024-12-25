

-- @testpoint: 修改query_dop，explain performance prepare smp计划,执行成功,不发生core

--step1:创建表并插入数据,插入数据 expect:成功
create table t_explain_test_0089(col1 int, col2 int);
insert into t_explain_test_0089 values(1,1),(2,2);

--step2:修改quer_dop=2 expect:成功
set query_dop=2;

--step3:创建smp计划 expect:成功
prepare t_test_prepare_072 as select count(*) from t_explain_test_0089;

--step4:执行explain performance expect:成功
explain performance execute t_test_prepare_072;

--step5:修改quer_dop=3,执行explain performance expect:成功
set query_dop=3;
explain performance execute t_test_prepare_072;

--step6:清理环境 expect:成功
drop table t_explain_test_0089;
