-- @testpoint: Regress, Function, SQL_Cluster, 验证聚簇操作对更新数据的影响
-- @owner: sunhuiying 
--step1：创建用户和表（前置条件）；expect：成功
DROP USER IF EXISTS u_cluster_01;
CREATE USER u_cluster_01 WITH PASSWORD 'Password1@';
CREATE TABLE clstr_tst_s (rf_a SERIAL PRIMARY KEY, b INT);
CREATE TABLE clstr_tst (a SERIAL PRIMARY KEY, b INT, c TEXT, d TEXT, CONSTRAINT clstr_tst_con FOREIGN KEY (b) REFERENCES clstr_tst_s);
CREATE INDEX clstr_tst_b ON clstr_tst (b);
CREATE INDEX clstr_tst_c ON clstr_tst (c);
CREATE INDEX clstr_tst_c_b ON clstr_tst (c,b);
CREATE INDEX clstr_tst_b_c ON clstr_tst (b,c);

--step2：插入数据；expect：成功
INSERT INTO clstr_tst_s (b) VALUES (0);
INSERT INTO clstr_tst_s (b) SELECT b FROM clstr_tst_s;
INSERT INTO clstr_tst_s (b) SELECT b FROM clstr_tst_s;
INSERT INTO clstr_tst_s (b) SELECT b FROM clstr_tst_s;
INSERT INTO clstr_tst_s (b) SELECT b FROM clstr_tst_s;
INSERT INTO clstr_tst_s (b) SELECT b FROM clstr_tst_s;

INSERT INTO clstr_tst (b, c) VALUES (11, 'once'),(10, 'diez'),(31, 'treinta y uno'),(22, 'veintidos'),(3, 'tres'),(20, 'veinte'),(23, 'veintitres'),(21, 'veintiuno'),(4, 'cuatro'),(14, 'catorce'),(2, 'dos'),(18, 'dieciocho'),(27, 'veintisiete'),(25, 'veinticinco'),(13, 'trece'),(28, 'veintiocho'),(32, 'treinta y dos'),(5, 'cinco'),(29, 'veintinueve'),(1, 'uno'),(24, 'veinticuatro'),(30, 'treinta'),(12, 'doce'),(17, 'diecisiete'),(9, 'nueve'),(19, 'diecinueve'),(26, 'veintiseis'),(15, 'quince'),(7, 'siete'),(16, 'dieciseis'),(8, 'ocho');
INSERT INTO clstr_tst (b, c, d) VALUES (6, 'seis', repeat('xyzzy', 100000));

--step3：对表进行聚簇操作；expect：成功
CLUSTER clstr_tst_c ON clstr_tst;

--step4：更新数据并验证聚簇后的数据顺序是否保持一致；expect：成功
BEGIN;
UPDATE clstr_tst SET c = 'updated' WHERE b = 11;
CLUSTER clstr_tst_c ON clstr_tst;
SELECT a,b,c,substring(d for 30), length(d) FROM clstr_tst ORDER BY c;
COMMIT;

--step5：清理环境；expect：成功
DROP TABLE clstr_tst;
DROP TABLE clstr_tst_s;
DROP USER u_cluster_01;