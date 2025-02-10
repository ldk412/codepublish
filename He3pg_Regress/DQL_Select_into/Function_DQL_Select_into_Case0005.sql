-- @testpoint: Regress, Function, DQL_Select_into, CREATE TABLE AS/SELECT INTO 在函数中使用
-- @owner: sunhuiying

-- 创建示例表 int8_tbl
CREATE TABLE int8_tbl (q1 int8, q2 int8);
INSERT INTO int8_tbl VALUES (123, 456);
INSERT INTO int8_tbl VALUES (123, 4567890123456789);
INSERT INTO int8_tbl VALUES (4567890123456789, 123);
INSERT INTO int8_tbl VALUES (4567890123456789, 4567890123456789);
INSERT INTO int8_tbl VALUES (4567890123456789, -4567890123456789);

--step1：创建函数；expect：成功
CREATE FUNCTION create_created_table() RETURNS VOID
AS $$
    CREATE TABLE created_table AS SELECT * FROM int8_tbl;
    $$ LANGUAGE SQL;

--step2：调用函数；expect：成功
SELECT create_created_table();

-- 验证表创建成功
SELECT * FROM created_table;

-- 清理表
DROP TABLE created_table;
DROP FUNCTION create_created_table;

-- 清理示例表
DROP TABLE int8_tbl;