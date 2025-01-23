-- @owner: linruichao
-- @testpoint: 创建索引时指定rownum报错

--step1:建表并插入数据 expect:成功
drop table if exists t_ddl_index_0263;
create table t_ddl_index_0263(id int);
insert into t_ddl_index_0263 values(10);

--step2:创建索引,指定rownum expect:合理报错
drop index if exists i_ddl_index_0263;
create index i_ddl_index_0263 on t_ddl_index_0263(id);

--step3:清理环境 expect:成功
drop table t_ddl_index_0263 cascade;