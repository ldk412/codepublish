-- @testpoint: Regress, Function, SQL_Join, JOINS 和 VIEW 的测试
-- @owner: sunhuiying
--step1: 创建临时表 zt1、zt2 和 zt3；expect: 成功
CREATE TEMP TABLE zt1 (f1 INT PRIMARY KEY);
CREATE TEMP TABLE zt2 (f2 INT PRIMARY KEY);
CREATE TEMP TABLE zt3 (f3 INT PRIMARY KEY);

--step2: 创建视图 zv1；expect: 成功
CREATE TEMP VIEW zv1 AS SELECT f1, 'dummy'::TEXT AS junk FROM zt1;

--step3: 清理临时表和视图；expect: 成功

drop view zv1;
DROP TABLE zt1;
DROP TABLE zt2;
DROP TABLE zt3;
