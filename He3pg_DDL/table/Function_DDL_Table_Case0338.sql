-- @owner: songjing20
-- @date: 2023-08-11
-- @testpoint: 创建段页式表时指定有限额表空间，创建表失败，合理报错

--step1:创建表空间，指定限额;expect:成功
drop tablespace if exists tsp_table_0338;
create tablespace tsp_table_0338 relative location 'tsp_table_0338' maxsize '1000M';

--step2:创建段页式表，指定表空间;expect:报错
drop table if exists t_table_0338 cascade;
create table t_table_0338(id int,name text) with (segment=on) tablespace tsp_table_0338;

--step3:清理环境;expect:成功
drop tablespace tsp_table_0338;
