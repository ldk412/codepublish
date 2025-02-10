-- @testpoint: Regress, Function, Aggregates
-- @owner: zhangwenlin
DROP TABLE  IF EXISTS VARCHAR_TBL;
CREATE TABLE VARCHAR_TBL(f1 varchar(1));
INSERT INTO VARCHAR_TBL (f1) VALUES ('a');
INSERT INTO VARCHAR_TBL (f1) VALUES ('A');

-- 测试 string_agg 函数，成功
select string_agg(a,',') from (values('aaaa'),('bbbb'),('cccc')) g(a);

-- 测试 string_agg 函数，成功
select string_agg(a,',') from (values('aaaa'),(null),('bbbb'),('cccc')) g(a);

-- 测试 string_agg 函数，成功
select string_agg(a,'AB') from (values(null),(null),('bbbb'),('cccc')) g(a);

-- 测试 string_agg 函数，成功
select string_agg(a,',') from (values(null),(null)) g(a);

-- 测试 string_agg 函数，成功
select string_agg(distinct f1, ',' order by f1) from varchar_tbl;

-- -- 测试 string_agg 函数，预期失败（类型不匹配）
-- select string_agg(distinct f1::text, ',' order by f1) from varchar_tbl;--fail
--
-- -- 测试 string_agg 函数，预期失败（类型不匹配）
-- select string_agg(distinct f1, ',' order by f1::text) from varchar_tbl;--fail

-- 测试 string_agg 函数，成功
select string_agg(distinct f1::text, ',' order by f1::text) from varchar_tbl;

-- 测试 string_agg 函数，成功
create table bytea_test_table(v bytea);

-- 测试 string_agg 函数，成功
select string_agg(v, '') from bytea_test_table;

-- 测试 string_agg 函数，成功
insert into bytea_test_table values(decode('ff','hex'));

-- 测试 string_agg 函数，成功
select string_agg(v, '') from bytea_test_table;

-- 测试 string_agg 函数，成功
insert into bytea_test_table values(decode('aa','hex'));

-- 测试 string_agg 函数，成功
select string_agg(v, '') from bytea_test_table;

-- 测试 string_agg 函数，成功
select string_agg(v, NULL) from bytea_test_table;

-- 测试 string_agg 函数，成功
select string_agg(v, decode('ee', 'hex')) from bytea_test_table;

-- 删除表 bytea_test_table，成功
drop table bytea_test_table;