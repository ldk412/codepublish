--

-- @testpoint: 创建列存普通表 ,创建唯一索引后,修改索引字段类型

--step1:建表 expect:成功
drop table if exists t_column_unique_0265;
create table t_column_unique_0265(id1 int,id2 int) with(orientation=column);

--step2:创建唯一索引 expect:成功
drop index if exists i_column_unique_0265;
create unique index i_column_unique_0265 on t_column_unique_0265 using btree(id1,id2);

--step3:修改索引字段 expect:成功
alter table t_column_unique_0265 modify (id2 bool);

--step4:清理环境 expect:成功
drop table if exists t_column_unique_0265 cascade;