-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 1: setup
drop view if exists nums;
DROP VIEW IF EXISTS sums_1_100;
DROP table if exists tree cascade ;
drop table if exists department cascade ;
drop table if exists INT8_TBL;
drop table if exists test;
drop table if exists graph;
drop table if exists y;
drop table if exists parent cascade;
drop table if exists child1 cascade;
drop table if exists child2 cascade;
drop table if exists yy cascade;
drop table if exists bug6051 cascade;
drop table if exists bug6051_2 cascade;
drop rule if exists bug6051_ins on bug6051 cascade ;
drop table if exists a;
drop table if exists department;
drop table if exists tenk1;
drop table if exists tree;

CREATE TABLE INT8_TBL(q1 int8, q2 int8);
CREATE TABLE test (a int4);
CREATE TABLE a (aa bigint);
CREATE TABLE department (
                            id INTEGER PRIMARY KEY,  -- department ID
                            parent_department INTEGER REFERENCES department, -- upper department ID
                            name TEXT -- department name
);
CREATE TABLE tenk1 (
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
CREATE TABLE tree(
                     id INTEGER PRIMARY KEY,
                     parent_id INTEGER REFERENCES tree(id)
);
