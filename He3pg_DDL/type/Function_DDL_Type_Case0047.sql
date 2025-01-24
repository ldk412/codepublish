-- @owner: zhangshuai3
-- @testpoint:利用自定义数据类型作为表的字段类型后，强制删除定义的数据类型，查询表

--step1:自定义类型;expect:成功
create type type01 as
(
    t1 int,
    t2 text
);
--step2:建表，插入数据;expect:成功
create table t_type_0047
(
    c_int  int,
    c_tpye type01
);
insert into t_type_0047
values (1, (1, 'asd'));
select *
from t_type_0047;
--step3:强制删除自定义类型;expect:成功
drop type type01 cascade;
--step4:查询表;expect:查询成功，只有一个字段
select *
from t_type_0047;
--step5:删除表;expect:成功
drop table t_type_0047;