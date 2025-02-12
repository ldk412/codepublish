-- @testpoint: Regress, Function, DDL_Create_Table
-- @owner: huangwei
-- 创建继承表
-- pg12以上版本不支持WITH OIDS，直接去除
CREATE TABLE person (
	name 		text,
	age			int4,
	location 	point
);
CREATE TABLE emp (
	salary 		int4,
	manager 	name
) INHERITS (person);
CREATE TABLE student (
	gpa 		float8
) INHERITS (person);
CREATE TABLE stud_emp (
	percent 	int4
) INHERITS (emp, student);
-- 预期成功：合并多个继承定义

DROP TABLE IF EXISTS person CASCADE;
