-- @testpoint: Regress, Function, SQL_Cluster, 验证聚簇操作对临时表的影响
-- @owner: sunhuiying 
--step1：创建用户和表（前置条件）；expect：成功
DROP USER IF EXISTS u_cluster_01;
CREATE USER u_cluster_01 WITH PASSWORD 'Password1@';

--step2：创建临时表并插入数据；expect：成功
CREATE TEMP TABLE clstr_temp (col1 INT PRIMARY KEY, col2 TEXT);
INSERT INTO clstr_temp VALUES (2, 'two'), (1, 'one');

--step3：对临时表进行聚簇操作；expect：成功
CLUSTER clstr_temp USING clstr_temp_pkey;

--step4：验证聚簇后的数据顺序；expect：成功
SELECT * FROM clstr_temp;

--step5：清理环境；expect：成功
DROP TABLE clstr_temp;
DROP USER u_cluster_01;