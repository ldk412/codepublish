
-- @testpoint: 使用rownum查询hash分区表,执行成功
-- @owner: yuchen

--step01:创建range分区表 expect:成功
drop table if exists t_dql_test_0062;
create table t_dql_test_0062(id int,name varchar,age int)
partition by hash(id);


--step02:使用rownum查询hash分区表 expect:成功
select rownum,* from t_dql_test_0062 order by id;
select rownum,* from t_dql_test_0062 where rownum < 5;

--step03:清理环境 expect:成功
drop table t_dql_test_0062;
