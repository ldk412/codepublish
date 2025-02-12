-- @testpoint: Regress, Function, DQL_Select_into, 创建列名数量一致的表（WITH NO DATA）
-- @owner: sunhuiying

-- 每次运行前清理环境
DROP TABLE IF EXISTS ctas_base;
DROP TABLE IF EXISTS ctas_nodata_2;

-- 创建基础表
CREATE TABLE ctas_base (i int, j int);
INSERT INTO ctas_base VALUES (1, 2);

-- 创建表并指定列名（正确）且使用 WITH NO DATA
CREATE TABLE ctas_nodata_2 (ii, jj) AS SELECT i, j FROM ctas_base WITH NO DATA;

-- 验证表数据
SELECT * FROM ctas_nodata_2; -- 期待输出：0行数据

-- 清理表
DROP TABLE ctas_base;
DROP TABLE ctas_nodata_2;