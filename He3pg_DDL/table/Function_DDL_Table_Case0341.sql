-- @testpoint: 使用“table of type”作为表中的列，PG不支持该语法，合理报错
-- @owner: jikang

--step1:创建类型; expect:成功
create type type_ddl_table_case0341 is table of numeric;

--step2:使用类型作为列名; expect:合理报错
create table t_ddl_table_case0341(a type_ddl_table_case0341);

--step3:清理type数据; expect:成功
drop type type_ddl_table_case0341 ;
