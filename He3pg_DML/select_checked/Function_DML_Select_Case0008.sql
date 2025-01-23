-- @testpoint: 两表联合查询,左连接的表中包含distinct字段
-- @owner: fanfada

--step1:创建表并在表内插入数据;expect:成功
drop table if exists t_select_0008_01;
drop table if exists t_select_0008_02;
create table t_select_0008_01(id varchar);
create table t_select_0008_02(id varchar);
insert into  t_select_0008_01 values(1),(2),(3),(4),(5),(6);
insert into t_select_0008_02 values(1),(1),(2),(2),(3),(3),(4),(4),(5),(5),(6),(6);

--step2:两表联合查询,左连接的表中包含distinct字段;expect:成功
select t_select_0008_01 .id from t_select_0008_01  left join (select distinct id from t_select_0008_02) as t_select_0008_02
on t_select_0008_01.id = t_select_0008_02.id;

--step3:清理环境;expect:成功
drop table  t_select_0008_01;
drop table  t_select_0008_02;
