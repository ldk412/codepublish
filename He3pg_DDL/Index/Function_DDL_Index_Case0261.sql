-- @owner: linruichao
-- @testpoint: 建立gist索引时开启buffering参数

--step1:创建表 expect:成功
drop table if exists t_ddl_index_0261;
create table t_ddl_index_0261(id int, c_point point);

--step2:插入数据 expect:成功
insert into t_ddl_index_0261 select id, point'(1, 2)' from (select * from generate_series(1, 200000) as id) as x;

--step3:建立gist索引时开启buffering参数 expect:成功
drop index if exists i_ddl_index_0261;
create index i_ddl_index_0261 on t_ddl_index_0261 using gist(c_point) with (buffering=on);

--step4:清理环境 expect:成功
drop table t_ddl_index_0261 cascade;