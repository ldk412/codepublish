-- @testpoint: Regress, Function, DDL_spgist
-- @owner:jiamin
--检查表是否存在，如果存在先删除表，预期成功
drop table if exists spgist_text_tbl;


--测试用例： 创建表 spgist_text_tbl，成功
create table spgist_text_tbl(id int4, t text);


--清理资源，成功
drop table if exists spgist_text_tbl;