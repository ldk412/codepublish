-- @testpoint: Regress, Function, SQL_Cluster, 验证聚簇操作对多表的影响
-- @owner: sunhuiying 
--step1：创建用户和表（前置条件）；expect：成功
DROP USER IF EXISTS u_cluster_01;
CREATE USER u_cluster_01 WITH PASSWORD 'Password1@';
CREATE TABLE clstr_1 (a INT PRIMARY KEY);
CREATE TABLE clstr_2 (a INT PRIMARY KEY);
CREATE TABLE clstr_3 (a INT PRIMARY KEY);

--step2：插入数据；expect：成功
INSERT INTO clstr_1 VALUES (2);
INSERT INTO clstr_1 VALUES (1);
INSERT INTO clstr_2 VALUES (2);
INSERT INTO clstr_2 VALUES (1);
INSERT INTO clstr_3 VALUES (2);
INSERT INTO clstr_3 VALUES (1);

--step3：对表进行聚簇操作；expect：成功
CLUSTER clstr_1_pkey ON clstr_1;
CLUSTER clstr_2 USING clstr_2_pkey;

--step4：验证聚簇后的数据顺序；expect：成功
SELECT * FROM clstr_1 UNION ALL
  SELECT * FROM clstr_2 UNION ALL
  SELECT * FROM clstr_3;

--step5：清理环境；expect：成功
DROP TABLE clstr_1;
DROP TABLE clstr_2;
DROP TABLE clstr_3;
DROP USER u_cluster_01;