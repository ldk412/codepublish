-- @testpoint: Regress, Function, DQL_Select_into, WITH NO DATA 和列名一致性测试
-- @owner: sunhuiying 
--step1：创建基础表；expect：成功
CREATE TABLE ctas_base (i int, j int);
INSERT INTO ctas_base VALUES (1, 2);

--step2：创建表并指定列名（错误）；expect：失败
CREATE TABLE ctas_nodata (ii, jj, kk) AS SELECT i, j FROM ctas_base;
-- expect：报错
-- ERROR:  too many column names were specified

--step3：创建表并指定列名（错误）；expect：失败
CREATE TABLE ctas_nodata (ii, jj, kk) AS SELECT i, j FROM ctas_base WITH NO DATA;
-- expect：报错
-- ERROR:  too many column names were specified

--step4：创建表并指定列名（正确）；expect：成功
CREATE TABLE ctas_nodata (ii, jj) AS SELECT i, j FROM ctas_base;

--step5：创建表并指定列名（正确）；expect：成功
CREATE TABLE ctas_nodata_2 (ii, jj) AS SELECT i, j FROM ctas_base WITH NO DATA;

--step6：创建表并指定列名（正确）；expect：成功
CREATE TABLE ctas_nodata_3 (ii) AS SELECT i, j FROM ctas_base;

--step7：创建表并指定列名（正确）；expect：成功
CREATE TABLE ctas_nodata_4 (ii) AS SELECT i, j FROM ctas_base WITH NO DATA;

-- 验证表数据
SELECT * FROM ctas_nodata;
-- expect：
-- ii | jj 
-- ----+----
--  1 |  2
-- (1 row)

SELECT * FROM ctas_nodata_2;
-- expect：
-- ii | jj 
-- ----+----
-- (0 rows)

SELECT * FROM ctas_nodata_3;
-- expect：
-- ii | j 
-- ----+---
--  1 | 2
-- (1 row)

SELECT * FROM ctas_nodata_4;
-- expect：
-- ii | j 
-- ----+---
-- (0 rows)

-- 清理表
DROP TABLE ctas_base;
DROP TABLE ctas_nodata;
DROP TABLE ctas_nodata_2;
DROP TABLE ctas_nodata_3;
DROP TABLE ctas_nodata_4;