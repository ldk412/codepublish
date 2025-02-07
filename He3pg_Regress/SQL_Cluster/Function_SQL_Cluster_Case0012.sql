-- @testpoint: Regress, Function, SQL_Cluster, 验证聚簇操作对MVCC安全性的影响
-- @owner: sunhuiying 
--step1：创建用户和表（前置条件）；expect：成功
DROP USER IF EXISTS u_cluster_01;
CREATE USER u_cluster_01 WITH PASSWORD 'Password1@';
CREATE TABLE clustertest (key INT PRIMARY KEY);

--step2：插入数据；expect：成功
INSERT INTO clustertest VALUES (10);
INSERT INTO clustertest VALUES (20);
INSERT INTO clustertest VALUES (30);
INSERT INTO clustertest VALUES (40);
INSERT INTO clustertest VALUES (50);

--step3：开始事务并更新数据；expect：成功
BEGIN;
UPDATE clustertest SET key = 100 WHERE key = 10;
UPDATE clustertest SET key = 35 WHERE key = 40;
UPDATE clustertest SET key = 60 WHERE key = 50;
UPDATE clustertest SET key = 70 WHERE key = 60;
UPDATE clustertest SET key = 80 WHERE key = 70;

--step4：对表进行聚簇操作；expect：成功
CLUSTER clustertest_pkey ON clustertest;

--step5：验证聚簇后的数据顺序；expect：成功
SELECT * FROM clustertest;

--step6：提交事务；expect：成功
COMMIT;

--step7：清理环境；expect：成功
DROP TABLE clustertest;
DROP USER u_cluster_01;