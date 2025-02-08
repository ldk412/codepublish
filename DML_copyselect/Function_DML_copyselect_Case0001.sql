-- @testpoint: Regress, Function, DML_copyselect
-- @owner: xuhaixia 
-- 创建表 test1，成功
CREATE TABLE test1 (id SERIAL, t TEXT);

-- 插入数据到 test1，成功
INSERT INTO test1 (t) VALUES ('a');
INSERT INTO test1 (t) VALUES ('b');
INSERT INTO test1 (t) VALUES ('c');
INSERT INTO test1 (t) VALUES ('d');
INSERT INTO test1 (t) VALUES ('e');

-- 创建表 test2，成功
CREATE TABLE test2 (id SERIAL, t TEXT);

-- 插入数据到 test2，成功
INSERT INTO test2 (t) VALUES ('A');
INSERT INTO test2 (t) VALUES ('B');
INSERT INTO test2 (t) VALUES ('C');
INSERT INTO test2 (t) VALUES ('D');
INSERT INTO test2 (t) VALUES ('E');

-- 创建视图 v_test1，成功
CREATE VIEW v_test1 AS SELECT 'v_' || t AS t FROM test1;