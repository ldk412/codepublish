-- @testpoint: Regress, Function, SQL_Join, 初始化聚集测试
-- @owner: sunhuiying 
--step1: 创建临时表 tenk1 和相关表；expect: 成功
CREATE TEMP TABLE tenk1 (unique1 INT, unique2 INT);
CREATE TEMP TABLE tenk_tbl (unique1 INT);

--step2: 查询数据；expect: 返回符合条件的行
SELECT count(*) FROM
  (SELECT tenk1.unique1 FROM tenk1) ss
  LEFT JOIN tenk_tbl ON ss.unique1 = tenk_tbl.unique1
    AND 4 = 4;

--step3: 清理临时表；expect: 成功
DROP TABLE tenk1;
DROP TABLE tenk_tbl;