-- @testpoint: Regress, Function, SQL_Cluster, 创建表和索引
-- @owner: sunhuiying 
--step1：创建用户和表；expect：成功
DROP USER IF EXISTS u_cluster_01;
CREATE USER u_cluster_01 WITH PASSWORD 'Password1@';
CREATE TABLE clstr_tst_s (rf_a SERIAL PRIMARY KEY, b INT);
CREATE TABLE clstr_tst (a SERIAL PRIMARY KEY, b INT, c TEXT, d TEXT, CONSTRAINT clstr_tst_con FOREIGN KEY (b) REFERENCES clstr_tst_s);
CREATE INDEX clstr_tst_b ON clstr_tst (b);
CREATE INDEX clstr_tst_c ON clstr_tst (c);
CREATE INDEX clstr_tst_c_b ON clstr_tst (c,b);
CREATE INDEX clstr_tst_b_c ON clstr_tst (b,c);

--step2：验证表和索引是否创建成功；expect：成功
SELECT relname FROM pg_class WHERE relname LIKE 'clstr_tst%' ORDER BY relname;

--step3：清理环境；expect：成功
DROP TABLE clstr_tst;
DROP TABLE clstr_tst_s;
DROP USER u_cluster_01;

