
-- @testpoint: 会话1查询全局临时表索引字段数据，会话二同时对全局临时表索引执行ALTER/DROP操作，合理报错

--step1: 创建源表并插入数据
drop table if exists t_create_table_as_006_01;
create table t_create_table_as_006_01(id int);
insert into t_create_table_as_006_01 values (1),(10);

--step2: create table as 指定创建全局临时表
drop table if exists t_create_table_as_006_02;
create global temp table t_create_table_as_006_02 as select * from t_create_table_as_006_01;

--step3: 为全局临时表创建索引
drop index if exists i_create_table_as_006;
create index i_create_table_as_006 on t_create_table_as_006_02(id);

--step4: 会话1查询全局临时表索引字段数据
select (id) from t_create_table_as_006_02;

--step5: 会话2同时对全局临时表执行ALTER/DROP索引操作
alter index i_create_table_as_006 rename to i_create_table_as_006_01;
drop index if exists i_create_table_as_006;

--step6: 清理环境
drop table if exists t_create_table_as_006_01;
drop table if exists t_create_table_as_006_02;