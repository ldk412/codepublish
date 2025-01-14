-- @owner: @qumin20145
-- @date: 2023/4/17
-- @testpoint: 表的字段的名称和类型精确匹配复合类型中的定义

--step1:创建复合类型; expect:成功
drop type if exists type0295 cascade;
create type type0295 as (c_int int, c_decimal decimal (38), c_char char(50));

--step2:建表; expect:成功
drop table if exists t_table_case0295 cascade;
create table t_table_case0295(
c_int int,
c_decimal decimal(38),
c_char char(50) default null);

--step3:插入数据; expect:成功
insert into t_table_case0295(c_int) values(-100),(100),(-2147483648),(2147483647),(null);
insert into t_table_case0295(c_decimal) values(-10.01),(10.01),(-9223372036854.775808),(9223372036.854775807),(null);
insert into t_table_case0295(c_char) values('abc123456789abc123456789abc123456789abc123456789'),('abc123456789abc123456789abc123456789a'),(null);

--step4:表的字段的名称和类型精确匹配复合类型中的定义(reloftype:复合类型的OID，0表示其他类型); expect:成功
alter table t_table_case0295 of type0295;
select relname from pg_class where reloftype > 0;

--step5:解除关联; expect:成功
alter table t_table_case0295 not of;
select reloftype,relname from pg_class where relname='t_table_case0295';

--step6:清理环境; expect:成功
drop type type0295 cascade;
drop table t_table_case0295 cascade;