-- @testpoint: Regress, Function, DDL_Tidscan
-- @owner: chaiziqi

-- 前提准备：创建表，预期成功
DROP TABLE IF EXISTS tidscan;
CREATE TABLE tidscan(id integer);

-- 测试用例1：插入少量数据，预期成功
INSERT INTO tidscan VALUES (1), (2), (3);

