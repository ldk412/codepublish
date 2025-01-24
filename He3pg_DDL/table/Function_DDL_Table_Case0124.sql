
-- @testpoint: 创建列为浮点类型的表，精度p超过1000或s非正整数时合理报错
-- @owner: jikang
drop table if exists table_1;
drop table if exists table_2;
drop table if exists table_3;
drop table if exists table_4;
drop table if exists table_5;
drop table if exists table_6;
drop table if exists table_7;
drop table if exists table_8;
create table table_2(a integer);
create table table_3(a integer);
create table table_4(a integer);
create table table_5(a integer);
create table table_6(a integer);
create table table_7(a integer);
create table table_8(a integer);
create table table_1(a integer);
drop table if exists table_2;
drop table if exists table_1;
drop table if exists table_3;
drop table if exists table_4;
drop table if exists table_5;
drop table if exists table_6;
drop table if exists table_7;
drop table if exists table_8;
