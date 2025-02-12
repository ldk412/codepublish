-- @testpoint: Regress, Function, DDL_Create_Table
-- @owner: huangwei

DROP TABLE IF EXISTS hobbies_r;
DROP TABLE IF EXISTS equipment_r;
DROP TABLE IF EXISTS onek;
-- 创建普通表
CREATE TABLE hobbies_r (
	name		text,
	person 		text
);
CREATE TABLE equipment_r (
	name 		text,
	hobby		text
);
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

DROP TABLE hobbies_r;
DROP TABLE equipment_r;
DROP TABLE onek;