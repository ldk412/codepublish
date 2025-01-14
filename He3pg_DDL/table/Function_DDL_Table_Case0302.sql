-- @owner: @qumin20145
-- @date: 2023/4/17
-- @testpoint: 从表中删除一个字段且该字段有外部依赖使用cascade删除

--step1:建表; expect:成功
drop table if exists t_table_case0302 cascade;
create table t_table_case0302(
 c_int integer,
 c_boolean boolean,
 c_decimal decimal(28),
 c_char char(20),
 c_blob blob);

--step2:插入数据; expect:成功
insert into t_table_case0302(c_int) values(1),(2),(10);
insert into t_table_case0302(c_int,c_boolean,c_decimal,c_char,c_blob) values(11,true,10.01,'abc126789','1011111');
insert into t_table_case0302(c_int,c_boolean,c_decimal,c_char,c_blob) values(12,false,-10.01,'abc89a456789a','1010110');

--step3:创建视图; expect:成功
drop view if exists v_table_case0302 cascade;
create view v_table_case0302 as select c_int, c_decimal from t_table_case0302;

--step4:从表中删除一个字段且该字段有外部依赖; expect:成功
alter table t_table_case0302 drop  column c_int cascade;

--step5:从表中删除一个字段且该字段无外部依赖直接删除; expect:成功
alter table t_table_case0302 drop  column c_blob;

--step6:清理环境; expect:成功
drop table t_table_case0302 cascade;