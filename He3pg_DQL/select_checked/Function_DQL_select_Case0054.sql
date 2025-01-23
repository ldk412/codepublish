
-- @testpoint: 使用rownum查询range分区表,执行成功
-- @owner: yuchen

--step01:创建range分区表 expect:成功
drop table if exists t_dql_test_0060;
create table t_dql_test_0060(c1 int , c2 int)
 partition by range (c2);

--step02:使用rownum查询range分区表 expect:成功
select rownum,* from t_dql_test_0060;
select rownum,* from t_dql_test_0060 where rownum < 5;

--step03:清理环境 expect:成功
drop table t_dql_test_0060;
