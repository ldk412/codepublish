-- @testpoint: 创建段页式表时指定有限额表空间，创建表失败，合理报错，海山不支持自定义表空间
-- @owner: jikang

--step1:创建表空间，指定限额;expect:成功
drop tablespace if exists tsp_table_0338;
create tablespace tsp_table_0338  location 'tsp_table_0338' ;
--     maxsize '1000M';

--step2:创建段页式表，指定表空间;expect:报错
-- drop table if exists t_table_0338 cascade;
-- create table t_table_0338(id int,name text) with (segment=on) tablespace tsp_table_0338;

--step3:清理环境;expect:成功
drop tablespace tsp_table_0338;
