-- @testpoint: Regress, Function, SQL_Join, 冗余合并连接测试
-- @owner: sunhuiying 
--step1: 创建临时表 j1_tbl 和 j2_tbl；expect: 成功
CREATE TEMP TABLE j1_tbl (i INT, k INT);
CREATE TEMP TABLE j2_tbl (i INT, k INT);

--step2: 插入测试数据；expect: 成功
INSERT INTO j1_tbl VALUES (1, 10), (2, 20), (3, 30);
INSERT INTO j2_tbl VALUES (1, 10), (2, 20), (3, 30);

--step3: 查询数据；expect: 返回连接结果
SELECT * FROM j1_tbl FULL JOIN j2_tbl ON j1_tbl.i = j2_tbl.i AND j1_tbl.i = j2_tbl.k;

--step4: 清理临时表；expect: 成功
DROP TABLE j1_tbl;
DROP TABLE j2_tbl;