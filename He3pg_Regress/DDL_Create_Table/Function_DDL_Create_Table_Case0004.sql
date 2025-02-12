-- @testpoint: Regress, Function, DDL_Create_Table
-- @owner: huangwei
-- 创建其他表

--city_budget类型不支持，替换为numeric(10, 2)
CREATE TABLE city (
	name		name,
	location 	box,
	budget 		numeric(10, 2)
);
CREATE TABLE dept (
	dname		name,
	mgrname 	text
);
CREATE TABLE slow_emp4000 (
	home_base	 box
);
CREATE TABLE fast_emp4000 (
	home_base	 box
);
CREATE TABLE road (
	name		text,
	thepath 	path
);
CREATE TABLE ihighway () INHERITS (road);
CREATE TABLE shighway (
	surface		text
) INHERITS (road);
CREATE TABLE real_city (
	pop			int4,
	cname		text,
	outline 	path
);

DROP TABLE IF EXISTS city;
DROP TABLE IF EXISTS dept;
DROP TABLE IF EXISTS slow_emp4000;
DROP TABLE IF EXISTS fast_emp4000;
DROP TABLE IF EXISTS road CASCADE;
DROP TABLE IF EXISTS real_city;