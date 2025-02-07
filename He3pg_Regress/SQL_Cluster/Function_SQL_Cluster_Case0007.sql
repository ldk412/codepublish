-- @testpoint: Regress, Function, SQL_Cluster, 验证分区表不能被聚簇
-- @owner: sunhuiying 
--step1：创建用户和分区表（前置条件）；expect：成功
DROP USER IF EXISTS u_cluster_01;
CREATE USER u_cluster_01 WITH PASSWORD 'Password1@';
CREATE TABLE clstrpart (a int) PARTITION BY RANGE (a);
CREATE INDEX clstrpart_idx ON clstrpart (a);

--step2：尝试对分区表进行聚簇操作；expect：失败
-- ERROR:  cannot mark index clustered in partitioned table
ALTER TABLE clstrpart CLUSTER ON clstrpart_idx;

--step3：清理环境；expect：成功
DROP TABLE clstrpart;
DROP USER u_cluster_01;