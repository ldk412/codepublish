

-- @testpoint: 设置replica identity值为using index记录命名索引覆盖的列的旧值
-- @owner: jikang

--step1:建表; expect:成功
drop table if exists t_table_case0298 cascade;
create table t_table_case0298(
 c_int integer not null,
 c_boolean boolean,
 c_decimal decimal(4,2),
 c_char char(20) default null
--  c_blob blob
                             );

--step2:创建索引; expect:成功
drop index if exists i_table_case0298;
create unique index i_table_case0298 on t_table_case0298 (c_int);

--step3:插入数据; expect:成功
insert into t_table_case0298(c_int) values(1),(2),(10);
insert into t_table_case0298(c_int,c_boolean,c_decimal,c_char) values(11,true,10.01,'abc126789'
--                                                                      , rawtohex('1011111')::blob
                                                                     );

--step4:设置replica identity值为using index记录命名索引覆盖的列的旧值; expect:成功
alter table t_table_case0298 replica identity using index i_table_case0298;
insert into t_table_case0298(c_int) values(23),(31);
select * from t_table_case0298;

--step5:清理环境; expect:成功
drop table t_table_case0298 cascade;
