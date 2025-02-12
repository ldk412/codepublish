-- @testpoint: Regress, Procedure, returning
-- @owner: ruanxiaodong 


-- 创建临时表
CREATE TEMP TABLE foo (f1 serial, f2 text, f3 int default 42);
-- 创建 int8_tbl 表
DROP TABLE IF EXISTS int8_tbl;
CREATE TABLE int8_tbl (
    q1 int8,
    q2 int8
);

-- 插入测试数据
INSERT INTO int8_tbl VALUES ('  123   ', '  456');
INSERT INTO int8_tbl VALUES ('123   ', '4567890123456789');
INSERT INTO int8_tbl VALUES ('4567890123456789', '123');
INSERT INTO int8_tbl VALUES (+4567890123456789, '4567890123456789');
INSERT INTO int8_tbl VALUES (+4567890123456789, '-4567890123456789');

-- 创建表 int4_tbl
DROP TABLE IF EXISTS int4_tbl;
CREATE TABLE int4_tbl (
    f1 int4 NOT NULL,
    f2 int4 NOT NULL
);

-- 插入示例数据
INSERT INTO int4_tbl (f1, f2) VALUES
(123456, 654321),
(789012, 210987),
(345678, 876543),
(901234, 432190);

-- 插入数据，成功
INSERT INTO foo (f2,f3)
  VALUES ('test', DEFAULT), ('More', 11), (upper('more'), 7+9)
  RETURNING *, f1+f3 AS sum;

-- 插入数据并使用子查询和初始化计划，成功
INSERT INTO foo SELECT f1+10, f2, f3+99 FROM foo
  RETURNING *, f1+112 IN (SELECT q1 FROM int8_tbl) AS subplan,
    EXISTS(SELECT * FROM int4_tbl) AS initplan;