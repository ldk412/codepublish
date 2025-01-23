
-- @testpoint: 使用rownum查询list分区表,执行成功
-- @owner: yuchen

--step01:创建range分区表 expect:成功
drop table if exists t_dql_test_0061;
create table t_dql_test_0061(id int,name varchar,age int)
partition by list(id);

--step02:使用rownum查询list分区表 expect:成功
select rownum,* from t_dql_test_0061;
select rownum,* from t_dql_test_0061 where rownum < 5 order by age desc;

--step03:清理环境 expect:成功
drop table t_dql_test_0061;
