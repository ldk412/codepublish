-- @testpoint: Regress, Function, SQL_Join, 创建表并插入数据
-- @owner: sunhuiying 
--step1: 创建临时表 zt1、zt2 和 zt3；expect: 成功
CREATE TEMP TABLE zt1 (f1 INT PRIMARY KEY);
CREATE TEMP TABLE zt2 (f2 INT PRIMARY KEY);
CREATE TEMP TABLE zt3 (f3 INT PRIMARY KEY);

--step2: 插入数据；expect: 成功
INSERT INTO zt1 VALUES (53);
INSERT INTO zt2 VALUES (53);

--step3: 清理临时表；expect: 成功
DROP TABLE zt1;
DROP TABLE zt2;
DROP TABLE zt3;