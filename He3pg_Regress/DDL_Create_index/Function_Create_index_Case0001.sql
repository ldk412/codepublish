-- @testpoint: Regress, Function, Create_index
-- @owner: zhangtao
-- 用例描述：创建B-tree索引
-- 创建SCHEMA collate_tests;
DROP SCHEMA IF EXISTS collate_tests CASCADE;
CREATE SCHEMA collate_tests;
-- 设置搜索路径
SET search_path = collate_tests;
-- 创建表
CREATE TABLE onek (
                      unique1		int4,
                      unique2		int4,
                      two			int4,
                      four		int4,
                      ten			int4,
                      twenty		int4,
                      hundred		int4,
                      thousand	int4,
                      twothousand	int4,
                      fivethous	int4,
                      tenthous	int4,
                      odd			int4,
                      even		int4,
                      stringu1	name,
                      stringu2	name,
                      string4		name
);



-- 创建B-tree索引，成功
CREATE INDEX onek_unique1 ON onek USING btree(unique1 int4_ops);

--清理环境
drop table onek;