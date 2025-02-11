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
CREATE TABLE INT8_TBL(q1 int8, q2 int8);
CREATE TABLE test (a int4);
drop table if exists parent cascade;
drop table if exists child1 cascade;
drop table if exists child2 cascade;
drop table if exists yy cascade;
drop table if exists bug6051 cascade;
drop table if exists bug6051_2 cascade;
drop rule if exists bug6051_ins on bug6051 cascade ;
drop table a;
CREATE TABLE a (aa bigint);