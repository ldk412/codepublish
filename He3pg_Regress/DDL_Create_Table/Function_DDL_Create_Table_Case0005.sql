-- @testpoint: Regress, Function, DDL_Create_Table
-- @owner: huangwei
-- 创建多级继承表
CREATE TABLE a_star (
	class		char,
	a 			int4
);
CREATE TABLE b_star (
	b 			text
) INHERITS (a_star);
CREATE TABLE c_star (
	c 			name
) INHERITS (a_star);
CREATE TABLE d_star (
	d 			float8
) INHERITS (b_star, c_star);
-- 预期成功：合并多个继承定义
CREATE TABLE e_star (
	e 			int2
) INHERITS (c_star);
CREATE TABLE f_star (
	f 			polygon
) INHERITS (e_star);

DROP TABLE IF EXISTS a_star CASCADE;